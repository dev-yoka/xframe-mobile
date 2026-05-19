import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:xframe_mobile/auth/auth_controller.dart';
import 'package:xframe_mobile/auth/auth_failure.dart';
import 'package:xframe_mobile/auth/auth_failure_message.dart';
import 'package:xframe_mobile/auth/auth_state.dart';
import 'package:xframe_mobile/config/env.dart';
import 'package:xframe_mobile/config/prototype_config.dart';
import 'package:xframe_mobile/ui/components/xf_button.dart';
import 'package:xframe_mobile/ui/components/xf_text_field.dart';
import 'package:xframe_mobile/ui/tokens.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String? _emailError;
  String? _passwordError;
  String? _bannerError;
  bool _submitting = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  bool _validate() {
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    setState(() {
      _emailError = email.isEmpty ? 'Email is required' : null;
      _passwordError = password.isEmpty ? 'Password is required' : null;
      _bannerError = null;
    });
    return _emailError == null && _passwordError == null;
  }

  Future<void> _submit() async {
    if (!_validate()) {
      return;
    }
    setState(() {
      _submitting = true;
      _bannerError = null;
    });
    try {
      await ref.read(authControllerProvider.notifier).signIn(
            email: _emailController.text,
            password: _passwordController.text,
          );
    } on AuthFailure catch (e) {
      setState(() => _bannerError = e.userMessage);
    } finally {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  Future<void> _openForgotPassword() async {
    final uri = Uri.parse('${Env.priceframeBaseUrl}/forgot-password');
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      setState(() {
        _bannerError = 'Could not open the password reset page.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final loading = _submitting || authState is AuthAuthenticating;

    return CupertinoPageScaffold(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(XfTokens.space4),
          children: [
            const SizedBox(height: XfTokens.space4),
            _LoginHero(),
            const SizedBox(height: XfTokens.space6),
            Text(
              'Sign in',
              style: XfTokens.largeTitle.copyWith(
                color: CupertinoColors.label.resolveFrom(context),
              ),
            ),
            const SizedBox(height: XfTokens.space2),
            Text(
              'Use your PriceFRAME account to continue.',
              style: XfTokens.body.copyWith(
                color: CupertinoColors.secondaryLabel.resolveFrom(context),
              ),
            ),
            const SizedBox(height: XfTokens.space6),
            if (_bannerError != null) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(XfTokens.space3),
                decoration: BoxDecoration(
                  color: CupertinoColors.systemRed
                      .resolveFrom(context)
                      .withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(XfTokens.radiusMd),
                ),
                child: Text(
                  _bannerError!,
                  style: XfTokens.subhead.copyWith(
                    color: CupertinoColors.systemRed.resolveFrom(context),
                  ),
                ),
              ),
              const SizedBox(height: XfTokens.space4),
            ],
            XfTextField(
              label: 'Email',
              controller: _emailController,
              placeholder: 'you@company.com',
              keyboardType: TextInputType.emailAddress,
              autocorrect: false,
              errorText: _emailError,
              onChanged: (_) {
                if (_emailError != null) {
                  setState(() => _emailError = null);
                }
              },
            ),
            const SizedBox(height: XfTokens.space4),
            XfTextField(
              label: 'Password',
              controller: _passwordController,
              placeholder: 'Password',
              obscureText: true,
              autocorrect: false,
              errorText: _passwordError,
              onChanged: (_) {
                if (_passwordError != null) {
                  setState(() => _passwordError = null);
                }
              },
            ),
            const SizedBox(height: XfTokens.space6),
            XfButton(
              label: 'Sign in',
              fullWidth: true,
              loading: loading,
              onPressed: loading ? null : _submit,
            ),
            const SizedBox(height: XfTokens.space4),
            Center(
              child: CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: loading ? null : _openForgotPassword,
                child: const Text('Forgot password?'),
              ),
            ),
            if (kDebugMode) ...[
              const SizedBox(height: XfTokens.space8),
              Center(
                child: CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: loading
                      ? null
                      : () => ref
                          .read(authControllerProvider.notifier)
                          .devBypassLogin(),
                  child: Text(
                    'Skip login (dev)',
                    style: XfTokens.subhead.copyWith(
                      color: XfTokens.brandPrimary.resolveFrom(context),
                    ),
                  ),
                ),
              ),
              if (!PrototypeConfig.isEnabled) ...[
                const SizedBox(height: XfTokens.space2),
                Center(
                  child: Text(
                    'For mock UI: flutter run '
                    '--dart-define=PROTOTYPE_MODE=true',
                    textAlign: TextAlign.center,
                    style: XfTokens.caption1.copyWith(
                      color:
                          CupertinoColors.tertiaryLabel.resolveFrom(context),
                    ),
                  ),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

class _LoginHero extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(XfTokens.space6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(XfTokens.radiusLg),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            XfTokens.brandPrimary.resolveFrom(context),
            XfTokens.brandPrimary.resolveFrom(context).withValues(alpha: 0.7),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'xFRAME',
            style: XfTokens.title1.copyWith(
              color: CupertinoColors.white,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: XfTokens.space2),
          Text(
            'Pricing intelligence for your team',
            style: XfTokens.subhead.copyWith(
              color: CupertinoColors.white.withValues(alpha: 0.9),
            ),
          ),
        ],
      ),
    );
  }
}
