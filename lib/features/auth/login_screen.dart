import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:xframe_mobile/auth/auth_controller.dart';
import 'package:xframe_mobile/auth/auth_failure.dart';
import 'package:xframe_mobile/auth/auth_failure_message.dart';
import 'package:xframe_mobile/auth/auth_state.dart';
import 'package:xframe_mobile/config/env.dart';
import 'package:xframe_mobile/config/prototype_config.dart';
import 'package:xframe_mobile/ui/components/xf_button.dart';
import 'package:xframe_mobile/ui/components/xf_grid_background.dart';
import 'package:xframe_mobile/ui/components/xf_text_field.dart';
import 'package:xframe_mobile/ui/components/xf_wordmark.dart';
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
  int _mode = 0; // 0 = sign in, 1 = create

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
    if (!_validate()) return;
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
      if (mounted) setState(() => _submitting = false);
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

  void _ssoMock(String provider) {
    HapticFeedback.selectionClick();
    showCupertinoDialog<void>(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: Text('Continue with $provider'),
        content: Padding(
          padding: const EdgeInsets.only(top: XfTokens.space2),
          child: Text(
            '$provider single sign-on is wired in a later phase.\n'
            'This is a prototype preview.',
          ),
        ),
        actions: [
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final loading = _submitting || authState is AuthAuthenticating;
    final secondary = XfTokens.secondaryGrey.resolveFrom(context);
    final tertiary = CupertinoColors.tertiaryLabel.resolveFrom(context);
    final isSignIn = _mode == 0;

    return CupertinoPageScaffold(
      child: XfGridBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: XfTokens.space5),
            children: [
              const SizedBox(height: XfTokens.space8),
              const Center(child: XfWordmark.hero()),
              const SizedBox(height: XfTokens.space8),
              Text(
                isSignIn ? 'Welcome to xFRAME' : 'Create your account',
                style: XfTokens.title1.copyWith(
                  color: XfTokens.structural.resolveFrom(context),
                ),
              ),
              const SizedBox(height: XfTokens.space2),
              Text(
                isSignIn
                    ? 'Sign in to continue.'
                    : 'Use your work account to get started.',
                style: XfTokens.body.copyWith(color: secondary),
              ),
              const SizedBox(height: XfTokens.space5),
              CupertinoSlidingSegmentedControl<int>(
                groupValue: _mode,
                onValueChanged: (v) => setState(() => _mode = v ?? 0),
                children: const {
                  0: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: XfTokens.space4,
                      vertical: 6,
                    ),
                    child: Text('Sign in'),
                  ),
                  1: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: XfTokens.space4,
                      vertical: 6,
                    ),
                    child: Text('Create account'),
                  ),
                },
              ),
              const SizedBox(height: XfTokens.space5),
              _SsoButton(
                label: 'Continue with Apple',
                glyph: _SsoGlyph.apple,
                inverse: true,
                onPressed: loading ? null : () => _ssoMock('Apple'),
              ),
              const SizedBox(height: XfTokens.space2 + 2),
              _SsoButton(
                label: 'Continue with Google',
                glyph: _SsoGlyph.google,
                onPressed: loading ? null : () => _ssoMock('Google'),
              ),
              const SizedBox(height: XfTokens.space2 + 2),
              _SsoButton(
                label: 'Continue with Microsoft',
                glyph: _SsoGlyph.microsoft,
                onPressed: loading ? null : () => _ssoMock('Microsoft'),
              ),
              const SizedBox(height: XfTokens.space5),
              _OrDivider(),
              const SizedBox(height: XfTokens.space5),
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
              if (isSignIn) ...[
                const SizedBox(height: XfTokens.space2),
                Align(
                  alignment: Alignment.centerRight,
                  child: CupertinoButton(
                    padding: EdgeInsets.zero,
                    onPressed: loading ? null : _openForgotPassword,
                    child: Text(
                      'Forgot password?',
                      style: XfTokens.subhead.copyWith(
                        color: XfTokens.brandPrimary.resolveFrom(context),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: XfTokens.space4),
              XfButton(
                label: loading
                    ? 'Signing in…'
                    : (isSignIn ? 'Sign in' : 'Create account'),
                fullWidth: true,
                loading: loading,
                onPressed: loading ? null : _submit,
              ),
              const SizedBox(height: XfTokens.space5),
              Center(
                child: Text.rich(
                  TextSpan(
                    style: XfTokens.footnote.copyWith(color: tertiary),
                    children: const [
                      TextSpan(text: 'By continuing you agree to our '),
                      TextSpan(
                        text: 'Terms',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      TextSpan(text: ' and '),
                      TextSpan(
                        text: 'Privacy',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      TextSpan(text: '.'),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              if (kDebugMode) ...[
                const SizedBox(height: XfTokens.space6),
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
      ),
    );
  }
}

enum _SsoGlyph { apple, google, microsoft }

class _SsoButton extends StatelessWidget {
  const _SsoButton({
    required this.label,
    required this.glyph,
    required this.onPressed,
    this.inverse = false,
  });

  final String label;
  final _SsoGlyph glyph;
  final VoidCallback? onPressed;
  final bool inverse;

  @override
  Widget build(BuildContext context) {
    final disabled = onPressed == null;
    final bg = inverse
        ? XfTokens.structural.resolveFrom(context)
        : XfTokens.surface.resolveFrom(context);
    final fg = inverse
        ? XfTokens.onStructural.resolveFrom(context)
        : XfTokens.structural.resolveFrom(context);
    final border = inverse
        ? bg
        : XfTokens.hairlineColor.resolveFrom(context);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: disabled ? null : onPressed,
      child: AnimatedOpacity(
        duration: XfTokens.motionFast,
        opacity: disabled ? 0.5 : 1,
        child: Container(
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: XfTokens.space4),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(XfTokens.radiusMd),
            border: Border.all(color: border, width: XfTokens.border),
          ),
          child: Row(
            children: [
              SizedBox(width: 24, child: _SsoIcon(glyph: glyph, inverse: inverse)),
              const SizedBox(width: XfTokens.space3),
              Expanded(
                child: Text(
                  label,
                  style: XfTokens.headline.copyWith(
                    color: fg,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SsoIcon extends StatelessWidget {
  const _SsoIcon({required this.glyph, required this.inverse});

  final _SsoGlyph glyph;
  final bool inverse;

  @override
  Widget build(BuildContext context) {
    switch (glyph) {
      case _SsoGlyph.apple:
        return Icon(
          CupertinoIcons.app_badge,
          size: 22,
          color: inverse
              ? CupertinoColors.white
              : XfTokens.structural.resolveFrom(context),
        );
      case _SsoGlyph.google:
        return CustomPaint(
          size: const Size(22, 22),
          painter: _GoogleGPainter(),
        );
      case _SsoGlyph.microsoft:
        return CustomPaint(
          size: const Size(20, 20),
          painter: _MicrosoftPainter(),
        );
    }
  }
}

class _GoogleGPainter extends CustomPainter {
  static const _blue = Color(0xFF4285F4);
  static const _red = Color(0xFFEA4335);
  static const _yellow = Color(0xFFFBBC05);
  static const _green = Color(0xFF34A853);

  @override
  void paint(Canvas canvas, Size size) {
    final r = size.width / 2;
    final center = Offset(r, r);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.4
      ..strokeCap = StrokeCap.butt;

    // Four-color "G" approximation as ring arcs.
    final rect = Rect.fromCircle(center: center, radius: r - 2);
    canvas.drawArc(rect, -1.05, 1.55, false, paint..color = _blue);
    canvas.drawArc(rect, 0.5, 1.4, false, paint..color = _green);
    canvas.drawArc(rect, 1.9, 1.55, false, paint..color = _yellow);
    canvas.drawArc(rect, 3.45, 1.7, false, paint..color = _red);

    // Bar of the G.
    final bar = Paint()..color = _blue;
    canvas.drawRect(
      Rect.fromLTWH(center.dx, center.dy - 1.6, r - 1, 3.2),
      bar,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _MicrosoftPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width / 2 - 1;
    final h = size.height / 2 - 1;
    final p = Paint();
    canvas.drawRect(
      Rect.fromLTWH(0, 0, w, h),
      p..color = const Color(0xFFF25022),
    );
    canvas.drawRect(
      Rect.fromLTWH(w + 2, 0, w, h),
      p..color = const Color(0xFF7FBA00),
    );
    canvas.drawRect(
      Rect.fromLTWH(0, h + 2, w, h),
      p..color = const Color(0xFF00A4EF),
    );
    canvas.drawRect(
      Rect.fromLTWH(w + 2, h + 2, w, h),
      p..color = const Color(0xFFFFB900),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _OrDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final line = XfTokens.hairlineColor.resolveFrom(context);
    return Row(
      children: [
        Expanded(child: Container(height: 1, color: line)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: XfTokens.space3),
          child: Text(
            'OR',
            style: XfTokens.caption2.copyWith(
              color: XfTokens.secondaryGrey.resolveFrom(context),
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
        ),
        Expanded(child: Container(height: 1, color: line)),
      ],
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final red = XfTokens.brandPrimary.resolveFrom(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(XfTokens.space3 + 2),
      decoration: BoxDecoration(
        color: red.withOpacity(0.08),
        borderRadius: BorderRadius.circular(XfTokens.radiusMd),
        border: Border(left: BorderSide(color: red, width: 3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(CupertinoIcons.exclamationmark_octagon_fill,
              size: 18, color: red),
          const SizedBox(width: XfTokens.space2 + 2),
          Expanded(
            child: Text(
              message,
              style: XfTokens.subhead.copyWith(
                color: red,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
