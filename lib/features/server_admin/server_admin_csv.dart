// Hand-written RFC 4180 CSV parser, serializer and Ketesa-compatible user
// import validator. Uses no third-party CSV packages.
import 'dart:math';

import 'package:flutter/foundation.dart';

import 'server_admin_models.dart';

/// Parses RFC 4180 CSV text into rows of string cells.
///
/// Handles UTF-8 BOM, CRLF/LF/CR line endings, quoted fields, doubled quotes
/// (`""`), embedded commas and embedded newlines inside quoted fields. Skips
/// completely blank lines. Throws [FormatException] on unclosed quotes or
/// stray characters after a closing quote.
List<List<String>> parseCsvRows(String input) {
  var text = input;
  if (text.startsWith('\uFEFF')) {
    text = text.substring(1);
  }
  final rows = <List<String>>[];
  final row = <String>[];
  final cell = StringBuffer();
  var inQuotes = false;
  var fieldStart = true;
  var afterClosingQuote = false;
  var i = 0;
  final len = text.length;

  void finishRow() {
    row.add(cell.toString());
    cell.clear();
    final isBlank = row.length == 1 && row[0].trim().isEmpty;
    if (!isBlank) {
      rows.add(List<String>.unmodifiable(row));
    }
    row.clear();
    fieldStart = true;
    afterClosingQuote = false;
  }

  while (i < len) {
    final ch = text[i];
    if (inQuotes) {
      if (ch == '"') {
        if (i + 1 < len && text[i + 1] == '"') {
          cell.write('"');
          i += 2;
        } else {
          inQuotes = false;
          afterClosingQuote = true;
          i++;
        }
      } else {
        cell.write(ch);
        i++;
      }
      continue;
    }

    if (afterClosingQuote) {
      if (ch == ',') {
        row.add(cell.toString());
        cell.clear();
        fieldStart = true;
        afterClosingQuote = false;
        i++;
        continue;
      }
      if (ch == '\r') {
        if (i + 1 < len && text[i + 1] == '\n') i++;
        finishRow();
        i++;
        continue;
      }
      if (ch == '\n') {
        finishRow();
        i++;
        continue;
      }
      if (ch == ' ' || ch == '\t') {
        i++;
        continue;
      }
      throw FormatException(
        'Unexpected character "$ch" after closing quote at offset $i',
      );
    }

    if (fieldStart && ch == '"') {
      inQuotes = true;
      fieldStart = false;
      i++;
      continue;
    }

    if (ch == ',') {
      row.add(cell.toString());
      cell.clear();
      fieldStart = true;
      i++;
      continue;
    }
    if (ch == '\r') {
      if (i + 1 < len && text[i + 1] == '\n') i++;
      finishRow();
      i++;
      continue;
    }
    if (ch == '\n') {
      finishRow();
      i++;
      continue;
    }
    if (ch == '"') {
      throw FormatException('Unexpected quote inside unquoted field at $i');
    }

    cell.write(ch);
    fieldStart = false;
    i++;
  }

  if (inQuotes) {
    throw const FormatException('Unterminated quoted field in CSV');
  }

  if (!fieldStart || row.isNotEmpty || cell.isNotEmpty) {
    finishRow();
  }

  return List<List<String>>.unmodifiable(rows);
}

/// Serialises a table of rows to RFC 4180 CSV text.
String encodeCsvRows(List<List<String>> rows) {
  final buffer = StringBuffer();
  for (var r = 0; r < rows.length; r++) {
    final row = rows[r];
    for (var c = 0; c < row.length; c++) {
      if (c > 0) buffer.write(',');
      final value = row[c];
      final needsQuotes =
          value.contains(',') ||
          value.contains('"') ||
          value.contains('\n') ||
          value.contains('\r');
      if (needsQuotes) {
        buffer.write('"');
        buffer.write(value.replaceAll('"', '""'));
        buffer.write('"');
      } else {
        buffer.write(value);
      }
    }
    if (r < rows.length - 1) buffer.write('\r\n');
  }
  return buffer.toString();
}

// ---------------------------------------------------------------------------
// Ketesa-compatible CSV user import parsing & validation
// ---------------------------------------------------------------------------

const _trueValues = {'1', 'true', 'yes', 'on'};
const _falseValues = {'', '0', 'false', 'no', 'off', 'null', 'undefined'};

enum CsvConflictMode { stop, skip }

enum CsvUserIdMode { useIds, ignoreIds }

enum CsvPasswordMode { keepOrGenerate, generateAll }

@immutable
class CsvUserRow {
  const CsvUserRow({
    required this.rowNumber,
    required this.rawId,
    required this.displayname,
    this.password,
    this.admin = false,
    this.isGuest = false,
    this.deactivated = false,
    this.avatarUrl,
    this.userType,
    this.threepids = const [],
    this.extraFields = const {},
    this.originalCells = const {},
  });

  final int rowNumber;
  final String rawId;
  final String displayname;
  final String? password;
  final bool admin;
  final bool isGuest;
  final bool deactivated;
  final String? avatarUrl;
  final String? userType;
  final List<UserThreepid> threepids;
  final Map<String, Object?> extraFields;
  final Map<String, String> originalCells;
}

@immutable
class CsvImportStats {
  const CsvImportStats({
    required this.total,
    required this.withId,
    required this.withPassword,
    required this.adminCount,
    required this.guestCount,
    required this.deactivatedCount,
    required this.withAvatarCount,
    required this.userTypes,
  });

  final int total;
  final int withId;
  final int withPassword;
  final int adminCount;
  final int guestCount;
  final int deactivatedCount;
  final int withAvatarCount;
  final Map<String, int> userTypes;
}

@immutable
class CsvImportParseResult {
  const CsvImportParseResult({
    required this.ok,
    required this.headers,
    required this.rows,
    required this.errors,
    this.stats,
  });

  final bool ok;
  final List<String> headers;
  final List<CsvUserRow> rows;
  final List<String> errors;
  final CsvImportStats? stats;
}

/// Parses and validates a Ketesa-compatible user import CSV.
CsvImportParseResult parseUserImportCsv(String input) {
  final List<List<String>> table;
  try {
    table = parseCsvRows(input);
  } on FormatException catch (e) {
    return CsvImportParseResult(
      ok: false,
      headers: const [],
      rows: const [],
      errors: ['Malformed CSV: ${e.message}'],
    );
  }
  if (table.isEmpty) {
    return const CsvImportParseResult(
      ok: false,
      headers: [],
      rows: [],
      errors: ['The CSV file is empty.'],
    );
  }

  final rawHeaders = [for (final h in table.first) h.trim().toLowerCase()];
  final headerSet = rawHeaders.toSet();
  final errors = <String>[];

  for (final requiredCol in const ['id', 'displayname']) {
    if (!headerSet.contains(requiredCol)) {
      errors.add('Missing required column "$requiredCol".');
    }
  }
  if (errors.isNotEmpty) {
    return CsvImportParseResult(
      ok: false,
      headers: rawHeaders,
      rows: const [],
      errors: errors,
    );
  }

  final rows = <CsvUserRow>[];
  var withId = 0;
  var withPassword = 0;
  var adminCount = 0;
  var guestCount = 0;
  var deactivatedCount = 0;
  var withAvatarCount = 0;
  final userTypes = <String, int>{'default': 0};

  const handledColumns = {
    'id',
    'displayname',
    'password',
    'admin',
    'is_guest',
    'deactivated',
    'avatar_url',
    'user_type',
    'threepids',
    // Legacy react-admin export columns silently dropped per Ketesa docs.
    'name',
    'is_admin',
  };

  for (var r = 1; r < table.length; r++) {
    final rawRow = table[r];
    if (rawRow.length > rawHeaders.length) {
      errors.add(
        'Row $r has ${rawRow.length} columns; expected ${rawHeaders.length}.',
      );
      continue;
    }

    final cells = <String, String>{};
    for (var c = 0; c < rawHeaders.length; c++) {
      final key = rawHeaders[c];
      if (key.isEmpty) continue;
      cells[key] = c < rawRow.length ? rawRow[c].trim() : '';
    }

    bool parseBoolField(String field) {
      final raw = (cells[field] ?? '').trim().toLowerCase();
      if (_trueValues.contains(raw)) return true;
      if (_falseValues.contains(raw)) return false;
      errors.add(
        'Row $r: invalid boolean value "${cells[field]}" for "$field".',
      );
      return false;
    }

    final admin = parseBoolField('admin');
    final isGuest = parseBoolField('is_guest');
    final deactivated = parseBoolField('deactivated');

    final rawId = cells['id'] ?? '';
    final displayname = cells['displayname'] ?? '';
    final password = (cells['password'] ?? '').isEmpty
        ? null
        : cells['password'];
    final avatarUrl = (cells['avatar_url'] ?? '').isEmpty
        ? null
        : cells['avatar_url'];
    final userType = (cells['user_type'] ?? '').isEmpty
        ? null
        : cells['user_type'];

    final threepids = <UserThreepid>[];
    final rawThreepids = cells['threepids'] ?? '';
    if (rawThreepids.isNotEmpty) {
      for (final item in rawThreepids.split(',')) {
        final pair = item.trim();
        final colon = pair.indexOf(':');
        if (colon <= 0 || colon >= pair.length - 1) continue;
        final medium = pair.substring(0, colon).trim().toLowerCase();
        final address = pair.substring(colon + 1).trim();
        if (medium.isEmpty || address.isEmpty || address.contains(':')) {
          continue;
        }
        threepids.add(UserThreepid(medium: medium, address: address));
      }
    }

    final extra = <String, Object?>{
      for (final entry in cells.entries)
        if (!handledColumns.contains(entry.key) && entry.value.isNotEmpty)
          entry.key: entry.value,
    };

    if (rawId.isNotEmpty) withId++;
    if (password != null) withPassword++;
    if (admin) adminCount++;
    if (isGuest) guestCount++;
    if (deactivated) deactivatedCount++;
    if (avatarUrl != null) withAvatarCount++;
    final typeKey = userType ?? 'default';
    userTypes[typeKey] = (userTypes[typeKey] ?? 0) + 1;

    rows.add(
      CsvUserRow(
        rowNumber: r,
        rawId: rawId,
        displayname: displayname,
        password: password,
        admin: admin,
        isGuest: isGuest,
        deactivated: deactivated,
        avatarUrl: avatarUrl,
        userType: userType,
        threepids: List<UserThreepid>.unmodifiable(threepids),
        extraFields: Map<String, Object?>.unmodifiable(extra),
        originalCells: Map<String, String>.unmodifiable(cells),
      ),
    );
  }

  if (errors.isNotEmpty) {
    return CsvImportParseResult(
      ok: false,
      headers: rawHeaders,
      rows: rows,
      errors: List<String>.unmodifiable(errors),
    );
  }

  return CsvImportParseResult(
    ok: true,
    headers: rawHeaders,
    rows: List<CsvUserRow>.unmodifiable(rows),
    errors: const [],
    stats: CsvImportStats(
      total: rows.length,
      withId: withId,
      withPassword: withPassword,
      adminCount: adminCount,
      guestCount: guestCount,
      deactivatedCount: deactivatedCount,
      withAvatarCount: withAvatarCount,
      userTypes: Map<String, int>.unmodifiable(userTypes),
    ),
  );
}

// ---------------------------------------------------------------------------
// Secure random generators (passwords and random MXID localparts)
// ---------------------------------------------------------------------------

const _passwordAlphabet =
    'ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz23456789!@#%^&*-_';
const _localpartAlphabet = 'abcdefghijklmnopqrstuvwxyz0123456789';

String generateSecurePassword({int length = 20, Random? random}) {
  final rng = random ?? Random.secure();
  return List.generate(
    length,
    (_) => _passwordAlphabet[rng.nextInt(_passwordAlphabet.length)],
  ).join();
}

String generateRandomLocalpart({int length = 12, Random? random}) {
  final rng = random ?? Random.secure();
  return 'user_${List.generate(length, (_) => _localpartAlphabet[rng.nextInt(_localpartAlphabet.length)]).join()}';
}
