import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'chat_backend.dart';
import 'features/qr_login/qr_login_features.dart';
import 'features/qr_login/qr_login_screen.dart';
import 'l10n/app_localizations.dart';
import 'matrix_auth_service.dart';
import 'messaging_features.dart';
import 'widgets.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    required this.backend,
    required this.palette,
    this.onCancelAddAccount,
  });
  final ChatBackend backend;
  final AppPalette palette;

  /// Shown while adding a new account: returns to the previous account.
  final VoidCallback? onCancelAddAccount;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

/// Element X ChooseAccountProvider: matrix.org or another provider.
enum AccountProviderChoice { matrixOrg, other }

const matrixOrgHomeserver = 'https://matrix.org';

class _LoginScreenState extends State<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _server = TextEditingController(text: matrixOrgHomeserver);
  final _serverFocus = FocusNode();
  AccountProviderChoice _choice = AccountProviderChoice.matrixOrg;
  final _username = TextEditingController();
  final _password = TextEditingController();
  bool _busy = false;
  bool _visible = false;
  String? _error;
  ProviderDiscovery? _provider;
  int _generation = 0;

  @override
  void didUpdateWidget(covariant LoginScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.backend, widget.backend)) {
      _generation++;
      _busy = false;
      _provider = null;
      _error = null;
      _password.clear();
    }
  }

  bool _current(int generation, ChatBackend backend) =>
      mounted &&
      generation == _generation &&
      identical(backend, widget.backend);

  Future<void> _discover() async {
    final backend = widget.backend;
    if (backend is! MessagingFeatures || _busy) return;
    try {
      MatrixAuthService.providerUri(_server.text);
    } on FormatException {
      setState(
        () => _error = ParallaxLocalizations.of(
          context,
        ).t('login_error_invalid_provider'),
      );
      return;
    }
    final generation = ++_generation;
    final input = _server.text.trim();
    setState(() {
      _busy = true;
      _error = null;
      _provider = null;
    });
    try {
      final provider = await (backend as MessagingFeatures).discoverProvider(
        input,
      );
      if (!_current(generation, backend)) return;
      setState(() {
        _provider = provider;
        _server.text = provider.homeserver.toString();
        if (input.startsWith('@') && _username.text.isEmpty) {
          _username.text = input;
        }
      });
    } catch (_) {
      if (_current(generation, backend)) {
        setState(
          () => _error = ParallaxLocalizations.of(
            context,
          ).t('login_error_discover_failed'),
        );
      }
    } finally {
      if (_current(generation, backend)) setState(() => _busy = false);
    }
  }

  Future<void> _browserLogin(bool oidc) async {
    final backend = widget.backend;
    final provider = _provider;
    if (backend is! MessagingFeatures || provider == null || _busy) return;
    final generation = ++_generation;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await (backend as MessagingFeatures).loginWithBrowser(
        provider,
        oidc: oidc,
      );
    } catch (_) {
      if (_current(generation, backend)) {
        setState(
          () => _error = ParallaxLocalizations.of(
            context,
          ).t('login_error_browser_failed'),
        );
      }
    } finally {
      if (_current(generation, backend)) setState(() => _busy = false);
    }
  }

  Future<void> _qrLogin() async {
    if (_busy) return;
    setState(() => _error = null);
    await showQrLogin(
      context,
      backend: widget.backend,
      palette: widget.palette,
    );
  }

  void _chooseProvider(AccountProviderChoice choice) {
    if (_busy || choice == _choice) return;
    setState(() {
      _generation++;
      _choice = choice;
      _provider = null;
      _error = null;
      if (choice == AccountProviderChoice.matrixOrg) {
        _server.text = matrixOrgHomeserver;
      } else if (_isMatrixOrg(_server.text)) {
        _server.clear();
      }
    });
    if (choice == AccountProviderChoice.other) _serverFocus.requestFocus();
  }

  static bool _isMatrixOrg(String value) {
    final host = Uri.tryParse(
      value.contains('://') ? value.trim() : 'https://${value.trim()}',
    )?.host;
    return host == 'matrix.org' || host == 'matrix-client.matrix.org';
  }

  /// Host the user is about to sign in to, for the confirmation line.
  String? get _providerHost {
    final value = _server.text.trim();
    if (value.isEmpty) return null;
    if (_choice == AccountProviderChoice.matrixOrg) return 'matrix.org';
    try {
      return MatrixAuthService.providerUri(value).host;
    } on FormatException {
      return null;
    }
  }

  /// A full Matrix ID on another server cannot sign in to matrix.org.
  String? _providerMismatch() {
    if (_choice != AccountProviderChoice.matrixOrg) return null;
    final user = _username.text.trim();
    if (!user.startsWith('@')) return null;
    final colon = user.indexOf(':');
    if (colon < 0) return null;
    final domain = user.substring(colon + 1).toLowerCase();
    if (domain == 'matrix.org') return null;
    return ParallaxLocalizations.of(
      context,
    ).t('login_error_provider_mismatch', {'domain': domain});
  }

  @override
  void dispose() {
    _serverFocus.dispose();
    _server.dispose();
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_form.currentState!.validate() || _busy) return;
    final mismatch = _providerMismatch();
    if (mismatch != null) {
      setState(() => _error = mismatch);
      return;
    }
    final backend = widget.backend;
    final generation = ++_generation;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await backend.login(
        homeserver: backend is MessagingFeatures
            ? MatrixAuthService.providerUri(_server.text).toString()
            : _server.text.trim(),
        username: _username.text.trim(),
        password: _password.text,
      );
    } catch (_) {
      if (_current(generation, backend)) {
        setState(
          () => _error = ParallaxLocalizations.of(
            context,
          ).t('login_error_sign_in_failed'),
        );
      }
    } finally {
      if (_current(generation, backend)) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.palette;
    final features = widget.backend is MessagingFeatures;
    final password = _provider?.password ?? true;
    return Scaffold(
      appBar: widget.onCancelAddAccount == null
          ? null
          : AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              leadingWidth: 120,
              leading: TextButton.icon(
                key: const ValueKey('login-cancel-add'),
                onPressed: widget.onCancelAddAccount,
                icon: const Icon(Icons.arrow_back_rounded, size: 18),
                label: Text(
                  ParallaxLocalizations.of(context).t('common_back'),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
      body: GlowBackdrop(
        palette: p,
        child: SafeArea(
          // Full-screen login route on a desktop window: clear the shell's
          // top title-bar band so the scrollable does not extend under the
          // drag strip (which would block window dragging).
          minimum: (!kIsWeb && defaultTargetPlatform == TargetPlatform.windows)
              ? const EdgeInsets.only(top: kDesktopTitleBarHeight)
              : EdgeInsets.zero,
          child: LayoutBuilder(
            builder: (context, constraints) {
              // Desktop windows get a wide two-column layout that fits the
              // screen; phones keep the original scrolling column.
              final wide = constraints.maxWidth >= 840;
              return Center(
                child: SingleChildScrollView(
                  padding: wide
                      ? const EdgeInsets.fromLTRB(40, 24, 40, 24)
                      : const EdgeInsets.fromLTRB(28, 32, 28, 32),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: wide ? 1160 : 460),
                    child: Form(
                      key: _form,
                      child: wide
                          ? Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(child: _branding(p, wide: true)),
                                const SizedBox(width: 56),
                                SizedBox(
                                  width: 500,
                                  child: _signInPanel(p, features, password),
                                ),
                              ],
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                _branding(p, wide: false),
                                const SizedBox(height: 34),
                                _signInPanel(p, features, password),
                              ],
                            ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _branding(AppPalette p, {required bool wide}) {
    final l10n = ParallaxLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: BrandMark(palette: p, size: wide ? 84 : 68),
        ),
        SizedBox(height: wide ? 28 : 32),
        Eyebrow(l10n.t('login_eyebrow'), palette: p),
        const SizedBox(height: 12),
        Text(
          wide ? l10n.t('login_headline_wide') : l10n.t('login_headline'),
          style: TextStyle(
            fontSize: wide ? 54 : 49,
            height: 1.04,
            fontWeight: FontWeight.w700,
            letterSpacing: wide ? -2.8 : -2.5,
            color: p.foreground,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          l10n.t('login_tagline'),
          style: TextStyle(color: p.muted, fontSize: 16, height: 1.45),
        ),
      ],
    );
  }

  Widget _signInPanel(AppPalette p, bool features, bool password) {
    final l10n = ParallaxLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: p.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: p.stroke),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.t('login_panel_heading'),
                style: TextStyle(
                  color: p.secondary,
                  fontWeight: FontWeight.w800,
                  fontSize: 11,
                  letterSpacing: 1.8,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.t('login_account_provider'),
                style: TextStyle(
                  color: p.muted,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              _ProviderTile(
                palette: p,
                icon: Icons.public_rounded,
                title: 'matrix.org',
                subtitle: l10n.t('login_matrix_org_description'),
                selected: _choice == AccountProviderChoice.matrixOrg,
                onTap: _busy
                    ? null
                    : () => _chooseProvider(AccountProviderChoice.matrixOrg),
              ),
              const SizedBox(height: 8),
              _ProviderTile(
                palette: p,
                icon: Icons.dns_outlined,
                title: l10n.t('login_provider_other'),
                subtitle: l10n.t('login_provider_other_description'),
                selected: _choice == AccountProviderChoice.other,
                onTap: _busy
                    ? null
                    : () => _chooseProvider(AccountProviderChoice.other),
              ),
              const SizedBox(height: 18),
              if (_providerHost case final host?) ...[
                Text(
                  l10n.t('login_about_to_sign_in', {'host': host}),
                  style: TextStyle(
                    color: p.foreground,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
              ],
              TextFormField(
                controller: _server,
                focusNode: _serverFocus,
                enabled: !_busy,
                readOnly: _choice == AccountProviderChoice.matrixOrg,
                onChanged: (_) => setState(() {
                  _generation++;
                  _provider = null;
                  _error = null;
                }),
                keyboardType: TextInputType.url,
                textInputAction: TextInputAction.next,
                autocorrect: false,
                decoration: InputDecoration(
                  labelText: _choice == AccountProviderChoice.matrixOrg
                      ? l10n.t('login_homeserver_label')
                      : features
                      ? l10n.t('login_homeserver_or_id_label')
                      : l10n.t('login_homeserver_url_label'),
                  helperText: _choice == AccountProviderChoice.other
                      ? l10n.t('login_homeserver_helper')
                      : null,
                  helperMaxLines: 3,
                  prefixIcon: const Icon(Icons.dns_outlined),
                ),
                validator: (value) {
                  if (features) {
                    try {
                      MatrixAuthService.providerUri(value ?? '');
                      return null;
                    } on FormatException {
                      return l10n.t('login_validate_provider');
                    }
                  }
                  final uri = Uri.tryParse(value?.trim() ?? '');
                  return uri?.scheme == 'https' &&
                          uri!.host.isNotEmpty &&
                          uri.userInfo.isEmpty &&
                          !uri.hasQuery &&
                          !uri.hasFragment
                      ? null
                      : l10n.t('login_validate_https_url');
                },
              ),
              if (features) ...[
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: _busy ? null : _discover,
                  icon: const Icon(Icons.travel_explore),
                  label: Text(l10n.t('login_find_options')),
                ),
                if (_provider?.sso == true) ...[
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: _busy ? null : () => _browserLogin(false),
                    icon: const Icon(Icons.open_in_browser),
                    label: Text(l10n.t('login_continue_sso')),
                  ),
                ],
                if (_provider?.oidc == true) ...[
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: _busy ? null : () => _browserLogin(true),
                    icon: const Icon(Icons.open_in_browser),
                    label: Text(l10n.t('login_continue_oidc')),
                  ),
                ],
                if (_provider != null &&
                    !_provider!.password &&
                    !_provider!.sso &&
                    !_provider!.oidc)
                  Text(l10n.t('login_no_supported_methods')),
              ],
              if (password) ...[
                const SizedBox(height: 12),
                TextFormField(
                  controller: _username,
                  enabled: !_busy,
                  textInputAction: TextInputAction.next,
                  autocorrect: false,
                  decoration: InputDecoration(
                    labelText: l10n.t('login_username_label'),
                    prefixIcon: const Icon(Icons.alternate_email),
                  ),
                  validator: (v) => v == null || v.trim().isEmpty
                      ? l10n.t('login_validate_username')
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _password,
                  enabled: !_busy,
                  obscureText: !_visible,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _login(),
                  decoration: InputDecoration(
                    labelText: l10n.t('common_password'),
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      tooltip: _visible
                          ? l10n.t('login_hide_password')
                          : l10n.t('login_show_password'),
                      onPressed: () => setState(() => _visible = !_visible),
                      icon: Icon(
                        _visible
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                    ),
                  ),
                  validator: (v) => v == null || v.isEmpty
                      ? l10n.t('login_validate_password')
                      : null,
                ),
              ],
              if (_error != null) ...[
                const SizedBox(height: 14),
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
              const SizedBox(height: 22),
              if (password)
                AccentButton(
                  palette: p,
                  label: _busy
                      ? l10n.t('login_connecting')
                      : l10n.t('login_submit'),
                  icon: Icons.arrow_forward_rounded,
                  onPressed: _busy ? null : _login,
                ),
            ],
          ),
        ),
        if (qrLoginFeaturesOf(widget.backend)?.canSignInWithQrCode == true) ...[
          const SizedBox(height: 14),
          // Element X onboarding: "Sign in with QR code".
          SizedBox(
            height: 50,
            child: OutlinedButton.icon(
              onPressed: _busy ? null : _qrLogin,
              icon: const Icon(Icons.qr_code_scanner_rounded),
              label: Text(l10n.t('login_qr_code')),
            ),
          ),
        ],
        const SizedBox(height: 20),
        Text(
          features
              ? l10n.t('login_footer_features')
              : l10n.t('login_footer_basic'),
          style: TextStyle(color: p.muted, fontSize: 12, height: 1.4),
        ),
      ],
    );
  }
}

class _ProviderTile extends StatelessWidget {
  const _ProviderTile({
    required this.palette,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });
  final AppPalette palette;
  final IconData icon;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final p = palette;
    return Semantics(
      button: true,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: Material(
        color: selected ? p.raised : Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: selected ? p.accent : p.stroke,
                width: selected ? 2 : 1,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, color: selected ? p.accent : p.muted),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          color: p.foreground,
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        subtitle,
                        style: TextStyle(
                          color: p.muted,
                          fontSize: 12,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  selected
                      ? Icons.radio_button_checked_rounded
                      : Icons.radio_button_unchecked_rounded,
                  color: selected ? p.accent : p.muted,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
