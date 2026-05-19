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
    final secondary = CupertinoColors.secondaryLabel.resolveFrom(context);
    final tertiary = CupertinoColors.tertiaryLabel.resolveFrom(context);

    return CupertinoPageScaffold(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: XfTokens.space5),
          children: [
            const SizedBox(height: XfTokens.space6),
            const _LoginHero(),
            const SizedBox(height: XfTokens.space8),
            Text(
              'Welcome back',
              style: XfTokens.largeTitle.copyWith(
                color: CupertinoColors.label.resolveFrom(context),
              ),
            ),
            const SizedBox(height: XfTokens.space2),
            Text(
              'Sign in with your PriceFRAME account to continue.',
              style: XfTokens.body.copyWith(color: secondary),
            ),
            const SizedBox(height: XfTokens.space6),
            if (_bannerError != null) ...[
              _ErrorBanner(message: _bannerError!),
              const SizedBox(height: XfTokens.space4),
            ],
            XfTextField(
              label: 'Email',
              controller: _emailController,
              placeholder: 'you@company.com',
              keyboardType: TextInputType.emailAddress,
              autocorrect: false,
              prefixIcon: CupertinoIcons.mail,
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
              placeholder: 'Enter your password',
              obscureText: true,
              autocorrect: false,
              prefixIcon: CupertinoIcons.lock,
              errorText: _passwordError,
              onChanged: (_) {
                if (_passwordError != null) {
                  setState(() => _passwordError = null);
                }
              },
            ),
            const SizedBox(height: XfTokens.space3),
            Align(
              alignment: Alignment.centerRight,
              child: CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: loading ? null : _openForgotPassword,
                child: Text(
                  'Forgot password?',
                  style: XfTokens.subhead.copyWith(
                    color: XfTokens.brandPrimary.resolveFrom(context),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: XfTokens.space5),
            XfButton(
              label: loading ? 'Signing in…' : 'Sign in',
              fullWidth: true,
              loading: loading,
              onPressed: loading ? null : _submit,
            ),
            const SizedBox(height: XfTokens.space6),
            Center(
              child: Text.rich(
                TextSpan(
                  style: XfTokens.footnote.copyWith(color: tertiary),
                  children: const [
                    TextSpan(text: 'Secured by '),
                    TextSpan(
                      text: 'PriceFRAME',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    TextSpan(text: ' · End-to-end encrypted'),
                  ],
                ),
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
                    style: XfTokens.caption1.copyWith(color: tertiary),
                  ),
                ),
              ],
            ],
            const SizedBox(height: XfTokens.space6),
          ],
        ),
      ),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final red = CupertinoColors.systemRed.resolveFrom(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(XfTokens.space3 + 2),
      decoration: BoxDecoration(
        color: red.withOpacity(0.1),
        borderRadius: BorderRadius.circular(XfTokens.radiusMd),
        border: Border.all(color: red.withOpacity(0.25)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(CupertinoIcons.xmark_octagon_fill, size: 18, color: red),
          const SizedBox(width: XfTokens.space2 + 2),
          Expanded(
            child: Text(
              message,
              style: XfTokens.subhead.copyWith(color: red),
            ),
          ),
        ],
      ),
    );
  }
}

class _LoginHero extends StatelessWidget {
  const _LoginHero();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 200,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(XfTokens.radius2xl),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            XfTokens.brand600,
            XfTokens.brand500,
            XfTokens.accent500,
          ],
          stops: [0.0, 0.55, 1.0],
        ),
        boxShadow: XfTokens.brandGlow(context),
      ),
      child: Stack(
        children: [
          // Decorative orbs — subtle radial bokeh for depth.
          Positioned(
            top: -60,
            right: -40,
            child: _Orb(
              size: 180,
              color: XfTokens.accent400.withOpacity(0.45),
            ),
          ),
          Positioned(
            bottom: -80,
            left: -30,
            child: _Orb(
              size: 220,
              color: XfTokens.brand300.withOpacity(0.35),
            ),
          ),
          // Faint grid overlay for a "techy" feel.
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(painter: _GridPainter()),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(XfTokens.space6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: XfTokens.space2 + 2,
                    vertical: XfTokens.space1 + 2,
                  ),
                  decoration: BoxDecoration(
                    color: CupertinoColors.white.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(XfTokens.radiusFull),
                    border: Border.all(
                      color: CupertinoColors.white.withOpacity(0.25),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: Color(0xFF34D399),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: XfTokens.space1 + 2),
                      Text(
                        'AI Pricing Agent',
                        style: XfTokens.caption2.copyWith(
                          color: CupertinoColors.white.withOpacity(0.95),
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: XfTokens.space3),
                Text(
                  'xFRAME',
                  style: XfTokens.display.copyWith(
                    color: CupertinoColors.white,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1.2,
                  ),
                ),
                const SizedBox(height: XfTokens.space1 + 2),
                Text(
                  'Pricing intelligence for your team.',
                  style: XfTokens.subhead.copyWith(
                    color: CupertinoColors.white.withOpacity(0.85),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Orb extends StatelessWidget {
  const _Orb({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color, color.withOpacity(0)],
        ),
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = CupertinoColors.white.withOpacity(0.06)
      ..strokeWidth = 1;
    const step = 28.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
