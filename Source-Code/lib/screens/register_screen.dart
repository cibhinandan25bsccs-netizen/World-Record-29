import 'package:flutter/services.dart' show AutofillHints;
import 'package:material_ui/material_ui.dart';

import '../services/auth_service.dart';
import '../theme/app_theme.dart';
import '../utils/auth_validators.dart';
import '../widgets/common_widgets.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({
    super.key,
    this.authService = const OfflineAuthService(),
    this.onRegistered,
    this.onBackToLogin,
  });

  final AuthService authService;
  final ValueChanged<AuthUser>? onRegistered;
  final VoidCallback? onBackToLogin;

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _confirmFieldKey = GlobalKey<FormFieldState<String>>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _submitted = false;
  bool _isSubmitting = false;
  bool _registered = false;
  bool _statusIsError = false;
  String? _statusMessage;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onPasswordChanged(String _) {
    if (_confirmPasswordController.text.isNotEmpty) {
      _confirmFieldKey.currentState?.validate();
    }
  }

  Future<void> _submitRegistration() async {
    if (_isSubmitting) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _submitted = true;
      _statusMessage = null;
      _registered = false;
    });

    if (!(_formKey.currentState?.validate() ?? false)) return;

    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    setState(() => _isSubmitting = true);

    try {
      final user = await widget.authService.signUpWithEmail(
        name: name,
        email: email,
        password: password,
      );
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _registered = true;
        _statusIsError = false;
        _statusMessage = 'Account created for ${user.email}.';
      });
      widget.onRegistered?.call(user);
    } on AuthException catch (error) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _registered = false;
        _statusIsError = true;
        _statusMessage = error.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _registered = false;
        _statusIsError = true;
        _statusMessage = 'Unable to create your account right now. Please try again.';
      });
    }
  }

  void _backToSignIn() {
    FocusScope.of(context).unfocus();
    if (widget.onBackToLogin != null) {
      widget.onBackToLogin!();
      return;
    }
    Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registration')),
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
                  child: _buildRegisterCard(context),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildRegisterCard(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return TrainTailCard(
      padding: const EdgeInsets.all(24),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const IconBadge(icon: Icons.person_add_outlined, size: 52),
            const SizedBox(height: 18),
            Text('Create your account', style: textTheme.headlineSmall),
            const SizedBox(height: 6),
            Text(
              'Register with your name, email, and password, or continue using Train Tail offline without an account.',
              style: textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 24),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Name',
                hintText: 'Your name',
                prefixIcon: Icon(Icons.person_outline),
              ),
              keyboardType: TextInputType.name,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.name],
              enabled: !_isSubmitting,
              validator: validateName,
              autovalidateMode: _submitted
                  ? AutovalidateMode.onUserInteraction
                  : AutovalidateMode.disabled,
            ),
            const SizedBox(height: 16),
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
              autovalidateMode: _submitted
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
                  onPressed: _isSubmitting
                      ? null
                      : () => setState(() => _obscurePassword = !_obscurePassword),
                  icon: Icon(
                    _obscurePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                ),
              ),
              textInputAction: TextInputAction.next,
              autocorrect: false,
              enableSuggestions: false,
              autofillHints: const [AutofillHints.newPassword],
              enabled: !_isSubmitting,
              validator: validatePassword,
              autovalidateMode: _submitted
                  ? AutovalidateMode.onUserInteraction
                  : AutovalidateMode.disabled,
              onChanged: _onPasswordChanged,
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: _confirmFieldKey,
              controller: _confirmPasswordController,
              obscureText: _obscureConfirmPassword,
              decoration: InputDecoration(
                labelText: 'Confirm password',
                hintText: 'Re-enter your password',
                prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  tooltip: _obscureConfirmPassword
                      ? 'Show confirm password'
                      : 'Hide confirm password',
                  onPressed: _isSubmitting
                      ? null
                      : () => setState(
                          () => _obscureConfirmPassword = !_obscureConfirmPassword,
                        ),
                  icon: Icon(
                    _obscureConfirmPassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                ),
              ),
              textInputAction: TextInputAction.done,
              autocorrect: false,
              enableSuggestions: false,
              enabled: !_isSubmitting,
              validator: (value) =>
                  validateConfirmPassword(value, _passwordController.text),
              autovalidateMode: _submitted
                  ? AutovalidateMode.onUserInteraction
                  : AutovalidateMode.disabled,
              onFieldSubmitted: (_) => _submitRegistration(),
            ),
            const SizedBox(height: 20),
            if (_statusMessage != null) ...[
              StatusBanner(
                message: _statusMessage!,
                isError: _statusIsError,
                isSuccess: _registered && !_statusIsError,
              ),
              const SizedBox(height: 16),
            ],
            FilledButton.icon(
              onPressed: _isSubmitting ? null : _submitRegistration,
              icon: _isSubmitting
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2.2),
                    )
                  : const Icon(Icons.person_add_outlined),
              label: Text(_isSubmitting ? 'Creating account...' : 'Create account'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _isSubmitting ? null : _backToSignIn,
              icon: const Icon(Icons.arrow_back),
              label: const Text('Back to sign in'),
            ),
            const SizedBox(height: 16),
            Text(
              'Offline mode stays available: use the back button to return without creating an account.',
              textAlign: TextAlign.center,
              style: textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}
