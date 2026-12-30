import 'package:flutter/services.dart' show AutofillHints;
import 'package:material_ui/material_ui.dart';

import '../services/auth_service.dart';
import '../theme/app_theme.dart';
import '../utils/auth_validators.dart';
import '../widgets/common_widgets.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    this.authService = const OfflineAuthService(),
    this.onSignedIn,
  });

  final AuthService authService;
  final ValueChanged<AuthUser>? onSignedIn;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _loginFormKey = GlobalKey<FormState>();
  final _resetFormKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _resetEmailController = TextEditingController();

  bool _obscurePassword = true;
  bool _submittedLogin = false;
  bool _submittedReset = false;
  bool _resetMode = false;
  bool _isSubmitting = false;
  bool _signedIn = false;
  bool _statusIsError = false;
  String? _statusMessage;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _resetEmailController.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() => _obscurePassword = !_obscurePassword);
  }

  void _enterResetMode() {
    FocusScope.of(context).unfocus();
    setState(() {
      _resetMode = true;
      _statusMessage = null;
      _statusIsError = false;
      if (_resetEmailController.text.trim().isEmpty) {
        _resetEmailController.text = _emailController.text.trim();
      }
    });
  }

  void _exitResetMode() {
    FocusScope.of(context).unfocus();
    setState(() {
      _resetMode = false;
      _statusMessage = null;
      _statusIsError = false;
      if (_emailController.text.trim().isEmpty) {
        _emailController.text = _resetEmailController.text.trim();
      }
    });
  }

  Future<void> _submitLogin() async {
    if (_isSubmitting) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _submittedLogin = true;
      _statusMessage = null;
    });

    if (!(_loginFormKey.currentState?.validate() ?? false)) return;

    final email = _emailController.text.trim();
    final password = _passwordController.text;
    setState(() => _isSubmitting = true);

    try {
      final user = await widget.authService.signInWithEmail(
        email: email,
        password: password,
      );
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _signedIn = true;
        _statusIsError = false;
        _statusMessage = 'Signed in as ${user.email}.';
      });
      widget.onSignedIn?.call(user);
    } on AuthException catch (error) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _statusIsError = true;
        _statusMessage = error.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _statusIsError = true;
        _statusMessage = 'Unable to sign in right now. Please try again.';
      });
    }
  }

  Future<void> _submitPasswordReset() async {
    if (_isSubmitting) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _submittedReset = true;
      _statusMessage = null;
    });

    if (!(_resetFormKey.currentState?.validate() ?? false)) return;

    final email = _resetEmailController.text.trim();
    setState(() => _isSubmitting = true);

    try {
      await widget.authService.sendPasswordResetEmail(email: email);
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _statusIsError = false;
        _statusMessage =
            'If an account exists for $email, a password reset link will be sent.';
      });
    } on AuthException catch (error) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _statusIsError = true;
        _statusMessage = error.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _statusIsError = true;
        _statusMessage = 'Unable to request a password reset right now. Please try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_resetMode ? 'Reset password' : 'Train Tail account')),
      body: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontal = AppLayout.horizontalPadding(constraints.maxWidth);
            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(horizontal, 24, horizontal, 32),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: _resetMode ? _buildResetCard(context) : _buildLoginCard(context),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLoginCard(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return TrainTailCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const IconBadge(icon: Icons.person_outline, size: 52),
          const SizedBox(height: 18),
          Text('Welcome back', style: textTheme.headlineSmall),
          const SizedBox(height: 6),
          Text(
            'Sign in to your account, or continue training offline without one.',
            style: textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24),
          Form(
            key: _loginFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    hintText: 'you@example.com',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autocorrect: false,
                  autofillHints: const [AutofillHints.email],
                  enabled: !_isSubmitting,
                  validator: validateEmail,
                  autovalidateMode: _submittedLogin
                      ? AutovalidateMode.onUserInteraction
                      : AutovalidateMode.disabled,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    hintText: 'At least 8 characters',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      tooltip: _obscurePassword ? 'Show password' : 'Hide password',
                      onPressed: _isSubmitting ? null : _togglePasswordVisibility,
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                    ),
                  ),
                  textInputAction: TextInputAction.done,
                  autocorrect: false,
                  enableSuggestions: false,
                  autofillHints: const [AutofillHints.password],
                  enabled: !_isSubmitting,
                  validator: validatePassword,
                  autovalidateMode: _submittedLogin
                      ? AutovalidateMode.onUserInteraction
                      : AutovalidateMode.disabled,
                  onFieldSubmitted: (_) => _submitLogin(),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: _isSubmitting ? null : _enterResetMode,
                    child: const Text('Forgot password?'),
                  ),
                ),
                const SizedBox(height: 4),
                if (_statusMessage != null) ...[
                  _AuthStatusBanner(
                    message: _statusMessage!,
                    isError: _statusIsError,
                    isSuccess: _signedIn,
                  ),
                  const SizedBox(height: 16),
                ],
                FilledButton.icon(
                  onPressed: _isSubmitting ? null : _submitLogin,
                  icon: _isSubmitting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2.2),
                        )
                      : const Icon(Icons.lock_open_outlined),
                  label: Text(_isSubmitting ? 'Signing in...' : 'Sign in'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Offline mode stays available: use the back button to return to Train Tail without signing in.',
            textAlign: TextAlign.center,
            style: textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }

  Widget _buildResetCard(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return TrainTailCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const IconBadge(icon: Icons.lock_outline, size: 52),
          const SizedBox(height: 18),
          Text('Forgot your password?', style: textTheme.headlineSmall),
          const SizedBox(height: 6),
          Text(
            'Enter your account email and we will process a password reset request.',
            style: textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24),
          Form(
            key: _resetFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _resetEmailController,
                  decoration: const InputDecoration(
                    labelText: 'Account email',
                    hintText: 'you@example.com',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  autocorrect: false,
                  autofillHints: const [AutofillHints.email],
                  enabled: !_isSubmitting,
                  validator: validateEmail,
                  autovalidateMode: _submittedReset
                      ? AutovalidateMode.onUserInteraction
                      : AutovalidateMode.disabled,
                  onFieldSubmitted: (_) => _submitPasswordReset(),
                ),
                const SizedBox(height: 20),
                if (_statusMessage != null) ...[
                  _AuthStatusBanner(
                    message: _statusMessage!,
                    isError: _statusIsError,
                    isSuccess: !_statusIsError,
                  ),
                  const SizedBox(height: 16),
                ],
                FilledButton.icon(
                  onPressed: _isSubmitting ? null : _submitPasswordReset,
                  icon: _isSubmitting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2.2),
                        )
                      : const Icon(Icons.email_outlined),
                  label: Text(_isSubmitting ? 'Requesting...' : 'Send reset link'),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: _isSubmitting ? null : _exitResetMode,
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Back to sign in'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AuthStatusBanner extends StatelessWidget {
  const _AuthStatusBanner({
    super.key,
    required this.message,
    required this.isError,
    this.isSuccess = false,
  });

  final String message;
  final bool isError;
  final bool isSuccess;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final background = isError
        ? scheme.errorContainer
        : isSuccess
            ? scheme.primaryContainer
            : scheme.surfaceContainerHighest;
    final foreground = isError
        ? scheme.onErrorContainer
        : isSuccess
            ? scheme.onPrimaryContainer
            : scheme.onSurface;
    final icon = isError
        ? Icons.error_outline
        : isSuccess
            ? Icons.check_circle_outline
            : Icons.info_outline;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: foreground),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: textTheme.bodyMedium?.copyWith(color: foreground),
            ),
          ),
        ],
      ),
    );
  }
}
