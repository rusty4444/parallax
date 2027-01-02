// Bulk CSV user import screen (Ketesa docs/csv-import.md parity).
//
// Picks or pastes a CSV file, parses and validates it with our hand-written
// RFC 4180 parser, previews stats, runs dry-run or live provisioning with
// progress, and lets the admin export skipped rows or generated passwords.
import 'dart:convert';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../../app_theme.dart';
import '../rooms_admin/admin_ui.dart';
import 'server_admin_api.dart';
import 'server_admin_csv.dart';
import 'server_admin_models.dart';
import 'server_admin_widgets.dart';

class UserCsvImportScreen extends StatefulWidget {
  const UserCsvImportScreen({
    super.key,
    required this.api,
    required this.palette,
    this.pickCsvFile,
  });

  final ServerAdminApi api;
  final AppPalette palette;

  /// Optional test hook returning `(fileName, csvContent)`.
  final Future<({String name, String content})?> Function()? pickCsvFile;

  @override
  State<UserCsvImportScreen> createState() => _UserCsvImportScreenState();
}

class _ImportRowOutcome {
  const _ImportRowOutcome({
    required this.row,
    required this.mxid,
    required this.status,
    this.generatedPassword,
    this.message,
  });

  final CsvUserRow row;
  final String mxid;
  final String status; // 'created' | 'skipped' | 'error'
  final String? generatedPassword;
  final String? message;
}

class _UserCsvImportScreenState extends State<UserCsvImportScreen> {
  String? _fileName;
  CsvImportParseResult? _parsed;
  bool _dryRun = true;
  CsvConflictMode _conflictMode = CsvConflictMode.stop;
  CsvUserIdMode _userIdMode = CsvUserIdMode.useIds;
  CsvPasswordMode _passwordMode = CsvPasswordMode.keepOrGenerate;

  bool _running = false;
  int _done = 0;
  int _total = 0;
  List<_ImportRowOutcome>? _outcomes;
  String? _haltError;
  bool _wasDryRun = true;

  Future<void> _pickFile() async {
    if (_running) return;
    try {
      if (widget.pickCsvFile != null) {
        final picked = await widget.pickCsvFile!();
        if (picked == null || !mounted) return;
        _loadCsv(picked.name, picked.content);
        return;
      }
      final file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: const ['csv', 'txt'],
        dialogTitle: 'Choose a CSV file',
      );
      if (file == null || !mounted) return;
      const maxBytes = 10 * 1024 * 1024;
      final length = await file.length();
      if (length != null && length > maxBytes) {
        if (!mounted) return;
        showAdminMessage(context, 'File exceeds 10 MiB limit.');
        return;
      }
      final builder = BytesBuilder(copy: false);
      await for (final chunk in file.xFile.openRead()) {
        if (builder.length + chunk.length > maxBytes) {
          if (!mounted) return;
          showAdminMessage(context, 'File exceeds 10 MiB limit.');
          return;
        }
        builder.add(chunk);
      }
      if (!mounted) return;
      final content = utf8.decode(builder.takeBytes(), allowMalformed: true);
      _loadCsv(file.name, content);
    } catch (e) {
      if (!mounted) return;
      showAdminMessage(context, 'Failed to open file: $e');
    }
  }

  Future<void> _pasteCsv() async {
    if (_running) return;
    final ctrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Paste CSV'),
        content: TextField(
          controller: ctrl,
          maxLines: 8,
          decoration: const InputDecoration(
            hintText: 'id,displayname,password,admin\nalice,Alice,,false',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogCtx, true),
            child: const Text('Parse'),
          ),
        ],
      ),
    );
    final text = ctrl.text;
    ctrl.dispose();
    if (ok == true && text.trim().isNotEmpty && mounted) {
      _loadCsv('pasted.csv', text);
    }
  }

  void _loadCsv(String name, String content) {
    final parsed = parseUserImportCsv(content);
    setState(() {
      _fileName = name;
      _parsed = parsed;
      _outcomes = null;
      _haltError = null;
    });
  }

  Future<void> _runImport() async {
    final parsed = _parsed;
    if (parsed == null || !parsed.ok || _running) return;

    if (!_dryRun) {
      final confirmed = await confirmAction(
        context,
        title: 'Run user import',
        message:
            'Provision up to ${parsed.rows.length} accounts on '
            '${widget.api.homeserverName ?? 'this server'}?',
        confirm: 'Start import',
      );
      if (!confirmed || !mounted) return;
    }

    setState(() {
      _running = true;
      _done = 0;
      _total = parsed.rows.length;
      _outcomes = null;
      _haltError = null;
      _wasDryRun = _dryRun;
    });

    final outcomes = <_ImportRowOutcome>[];
    String? haltError;
    final serverName = widget.api.homeserverName;

    for (final row in parsed.rows) {
      if (!mounted) return;
      var mxid = _userIdMode == CsvUserIdMode.ignoreIds || row.rawId.isEmpty
          ? toFullMxid(generateRandomLocalpart(), serverName)
          : toFullMxid(row.rawId, serverName);

      var resolved = false;
      var retries = 0;

      while (!resolved) {
        bool exists;
        try {
          await widget.api.getUser(mxid);
          exists = true;
        } on ServerAdminException catch (e) {
          if (e.statusCode == 404 || e.errcode == 'M_NOT_FOUND') {
            exists = false;
          } else {
            haltError = 'Row ${row.rowNumber}: ${e.displayMessage}';
            outcomes.add(
              _ImportRowOutcome(
                row: row,
                mxid: mxid,
                status: 'error',
                message: e.displayMessage,
              ),
            );
            break;
          }
        } catch (e) {
          haltError = 'Row ${row.rowNumber}: $e';
          outcomes.add(
            _ImportRowOutcome(
              row: row,
              mxid: mxid,
              status: 'error',
              message: e.toString(),
            ),
          );
          break;
        }

        if (exists) {
          if (_userIdMode == CsvUserIdMode.ignoreIds || row.rawId.isEmpty) {
            retries++;
            if (retries > 32) {
              outcomes.add(
                _ImportRowOutcome(
                  row: row,
                  mxid: mxid,
                  status: 'skipped',
                  message: 'Could not generate a unique MXID.',
                ),
              );
              resolved = true;
              continue;
            }
            mxid = toFullMxid(generateRandomLocalpart(), serverName);
            continue;
          }

          if (_conflictMode == CsvConflictMode.stop) {
            haltError = 'Row ${row.rowNumber}: $mxid already exists.';
            outcomes.add(
              _ImportRowOutcome(
                row: row,
                mxid: mxid,
                status: 'skipped',
                message: 'Already exists (stopped).',
              ),
            );
            break;
          }
          outcomes.add(
            _ImportRowOutcome(
              row: row,
              mxid: mxid,
              status: 'skipped',
              message: 'Already exists.',
            ),
          );
          resolved = true;
          continue;
        }

        // Determine password
        final bool generatePass =
            _passwordMode == CsvPasswordMode.generateAll ||
            row.password == null ||
            row.password!.isEmpty;
        final password = generatePass
            ? generateSecurePassword()
            : row.password!;

        if (!_dryRun) {
          try {
            await widget.api.upsertUser(
              mxid,
              UserUpsertPayload(
                password: password,
                displayname: row.displayname,
                admin: row.admin,
                deactivated: row.deactivated,
                avatarUrl: row.avatarUrl,
                userType: row.userType,
                threepids: row.threepids.isEmpty ? null : row.threepids,
                extraFields: {
                  ...row.extraFields,
                  if (row.isGuest) 'is_guest': true,
                },
              ),
            );
          } catch (e) {
            haltError = 'Row ${row.rowNumber}: ${errorMessageOf(e)}';
            outcomes.add(
              _ImportRowOutcome(
                row: row,
                mxid: mxid,
                status: 'error',
                message: errorMessageOf(e),
              ),
            );
            break;
          }
        }

        outcomes.add(
          _ImportRowOutcome(
            row: row,
            mxid: mxid,
            status: 'created',
            generatedPassword: generatePass ? password : null,
          ),
        );
        resolved = true;
      }

      if (!mounted) return;
      setState(() => _done++);
      if (haltError != null) break;
    }

    if (!mounted) return;
    setState(() {
      _running = false;
      _outcomes = outcomes;
      _haltError = haltError;
    });
  }

  String _buildSkippedCsv() {
    final headers = _parsed?.headers ?? const ['id', 'displayname'];
    final skipped = (_outcomes ?? const [])
        .where((o) => o.status == 'skipped')
        .toList();
    return encodeCsvRows([
      headers,
      for (final o in skipped)
        [for (final h in headers) o.row.originalCells[h] ?? ''],
    ]);
  }

  String _buildPasswordsCsv() {
    final created = (_outcomes ?? const [])
        .where((o) => o.status == 'created' && o.generatedPassword != null)
        .toList();
    return encodeCsvRows([
      const ['mxid', 'displayname', 'password'],
      for (final o in created)
        [o.mxid, o.row.displayname, o.generatedPassword!],
    ]);
  }

  Future<void> _exportCsv(String label, String csv) async {
    try {
      await SharePlus.instance.share(ShareParams(text: csv, subject: label));
    } catch (_) {
      if (!mounted) return;
      await copyToClipboard(context, csv, label: '$label copied to clipboard.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    final parsed = _parsed;
    final stats = parsed?.stats;
    final outcomes = _outcomes;

    return AdminPage(
      palette: p,
      title: 'CSV user import',
      busy: _running,
      body: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          AdminSection(
            palette: p,
            title: 'CSV source',
            footer:
                'Required columns: id and displayname. Optional: password, '
                'admin, is_guest, deactivated, avatar_url, user_type, threepids.',
            children: [
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_fileName != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Text(
                          'Loaded: $_fileName',
                          style: TextStyle(
                            color: p.foreground,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        FilledButton.icon(
                          onPressed: _running ? null : _pickFile,
                          icon: const Icon(Icons.upload_file_rounded, size: 18),
                          label: const Text(
                            'Choose CSV file',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        OutlinedButton.icon(
                          onPressed: _running ? null : _pasteCsv,
                          icon: const Icon(
                            Icons.content_paste_rounded,
                            size: 18,
                          ),
                          label: const Text(
                            'Paste CSV',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (parsed != null && !parsed.ok)
            AdminSection(
              palette: p,
              title: 'Validation errors',
              children: [
                for (final err in parsed.errors)
                  AdminTile(
                    palette: p,
                    icon: Icons.error_outline_rounded,
                    title: err,
                    destructive: true,
                  ),
              ],
            ),
          if (stats != null) ...[
            AdminSection(
              palette: p,
              title: 'Preview (${stats.total} rows)',
              children: [
                AdminTile(
                  palette: p,
                  title:
                      'Rows with ID: ${stats.withId} · With password: ${stats.withPassword}',
                  subtitle:
                      'Admins: ${stats.adminCount} · Guests: ${stats.guestCount} · '
                      'Deactivated: ${stats.deactivatedCount}',
                ),
              ],
            ),
            AdminSection(
              palette: p,
              title: 'Options',
              children: [
                SwitchListTile(
                  title: const Text('Simulate only (dry run)'),
                  subtitle: const Text(
                    'Check conflicts without creating accounts on the server',
                  ),
                  value: _dryRun,
                  onChanged: _running
                      ? null
                      : (v) => setState(() => _dryRun = v),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 8, 14, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      DropdownButtonFormField<CsvConflictMode>(
                        initialValue: _conflictMode,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          labelText: 'On existing user ID',
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: CsvConflictMode.stop,
                            child: Text('Stop on first conflict'),
                          ),
                          DropdownMenuItem(
                            value: CsvConflictMode.skip,
                            child: Text('Skip existing accounts'),
                          ),
                        ],
                        onChanged: _running
                            ? null
                            : (v) {
                                if (v != null) {
                                  setState(() => _conflictMode = v);
                                }
                              },
                      ),
                      const SizedBox(height: 10),
                      DropdownButtonFormField<CsvUserIdMode>(
                        initialValue: _userIdMode,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          labelText: 'User IDs',
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: CsvUserIdMode.useIds,
                            child: Text('Use IDs from CSV'),
                          ),
                          DropdownMenuItem(
                            value: CsvUserIdMode.ignoreIds,
                            child: Text('Ignore CSV IDs (generate random)'),
                          ),
                        ],
                        onChanged: _running
                            ? null
                            : (v) {
                                if (v != null) {
                                  setState(() => _userIdMode = v);
                                }
                              },
                      ),
                      const SizedBox(height: 10),
                      DropdownButtonFormField<CsvPasswordMode>(
                        initialValue: _passwordMode,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          labelText: 'Passwords',
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: CsvPasswordMode.keepOrGenerate,
                            child: Text('Use CSV password, generate if blank'),
                          ),
                          DropdownMenuItem(
                            value: CsvPasswordMode.generateAll,
                            child: Text('Generate random password for all'),
                          ),
                        ],
                        onChanged: _running
                            ? null
                            : (v) {
                                if (v != null) {
                                  setState(() => _passwordMode = v);
                                }
                              },
                      ),
                      const SizedBox(height: 14),
                      if (_running) ...[
                        LinearProgressIndicator(
                          value: _total == 0 ? null : _done / _total,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Processed $_done of $_total…',
                          style: TextStyle(color: p.muted),
                        ),
                      ] else
                        FilledButton(
                          onPressed: _runImport,
                          child: Text(
                            _dryRun ? 'Run dry-run simulation' : 'Start import',
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ],
          if (_haltError != null)
            AdminSection(
              palette: p,
              title: 'Import stopped',
              children: [
                AdminTile(
                  palette: p,
                  icon: Icons.error_outline_rounded,
                  title: _haltError!,
                  destructive: true,
                ),
              ],
            ),
          if (outcomes != null) ...[
            AdminSection(
              palette: p,
              title: _wasDryRun
                  ? 'Dry-run results (nothing created)'
                  : 'Import results',
              children: [
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Created: ${outcomes.where((o) => o.status == 'created').length} · '
                        'Skipped: ${outcomes.where((o) => o.status == 'skipped').length} · '
                        'Errors: ${outcomes.where((o) => o.status == 'error').length}',
                        style: TextStyle(
                          color: p.foreground,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          if (outcomes.any((o) => o.status == 'skipped'))
                            OutlinedButton.icon(
                              onPressed: () => _exportCsv(
                                'skippedRecords.csv',
                                _buildSkippedCsv(),
                              ),
                              icon: const Icon(
                                Icons.download_rounded,
                                size: 16,
                              ),
                              label: const Text('Export skipped CSV'),
                            ),
                          if (!_wasDryRun &&
                              outcomes.any(
                                (o) =>
                                    o.status == 'created' &&
                                    o.generatedPassword != null,
                              ))
                            OutlinedButton.icon(
                              onPressed: () => _exportCsv(
                                'generatedPasswords.csv',
                                _buildPasswordsCsv(),
                              ),
                              icon: const Icon(Icons.key_rounded, size: 16),
                              label: const Text('Export generated passwords'),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                for (final o in outcomes)
                  AdminTile(
                    palette: p,
                    icon: o.status == 'created'
                        ? Icons.check_circle_outline_rounded
                        : o.status == 'skipped'
                        ? Icons.skip_next_rounded
                        : Icons.error_outline_rounded,
                    title: o.mxid,
                    subtitle:
                        '${o.row.displayname} · ${o.status}'
                        '${o.message != null ? ' — ${o.message}' : ''}',
                    destructive: o.status == 'error',
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
