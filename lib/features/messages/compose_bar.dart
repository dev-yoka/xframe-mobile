import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:xframe_mobile/features/messages/attachment_sheet.dart';
import 'package:xframe_mobile/features/voice/voice_recording_sheet.dart';
import 'package:xframe_mobile/ui/tokens.dart';

class ComposeBar extends StatefulWidget {
  const ComposeBar({
    required this.onSend,
    this.enabled = true,
    super.key,
  });

  final ValueChanged<String> onSend;
  final bool enabled;

  @override
  State<ComposeBar> createState() => _ComposeBarState();
}

class _ComposeBarState extends State<ComposeBar> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();
  bool _focused = false;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      if (_focused != _focusNode.hasFocus) {
        setState(() => _focused = _focusNode.hasFocus);
      }
    });
    _controller.addListener(() {
      final has = _controller.text.trim().isNotEmpty;
      if (has != _hasText) {
        setState(() => _hasText = has);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isEmpty || !widget.enabled) return;
    HapticFeedback.lightImpact();
    widget.onSend(text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.viewPaddingOf(context).bottom;
    final fill = CupertinoDynamicColor.resolve(
      CupertinoColors.tertiarySystemFill,
      context,
    );
    final brand = XfTokens.brandPrimary.resolveFrom(context);
    final secondary =
        CupertinoColors.secondaryLabel.resolveFrom(context);
    final canSend = widget.enabled && _hasText;

    return Container(
      decoration: BoxDecoration(
        color: CupertinoDynamicColor.resolve(
          CupertinoColors.systemBackground,
          context,
        ),
        border: Border(
          top: BorderSide(
            color: CupertinoDynamicColor.resolve(
              CupertinoColors.separator,
              context,
            ),
            width: XfTokens.hairline,
          ),
        ),
      ),
      padding: EdgeInsets.fromLTRB(
        XfTokens.space2 + 2,
        XfTokens.space2 + 2,
        XfTokens.space2 + 2,
        bottom + XfTokens.space2 + 2,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _IconButton(
            icon: CupertinoIcons.plus,
            color: secondary,
            enabled: widget.enabled,
            onPressed: () => showAttachmentSheet(context),
          ),
          const SizedBox(width: 2),
          Expanded(
            child: AnimatedContainer(
              duration: XfTokens.motionFast,
              curve: XfTokens.motionStandard,
              decoration: BoxDecoration(
                color: fill,
                borderRadius: BorderRadius.circular(XfTokens.radiusXl),
                border: Border.all(
                  color: _focused
                      ? brand.withOpacity(0.4)
                      : CupertinoColors.separator.resolveFrom(context),
                  width: _focused
                      ? XfTokens.borderThick
                      : XfTokens.hairline,
                ),
              ),
              child: CupertinoTextField(
                controller: _controller,
                focusNode: _focusNode,
                enabled: widget.enabled,
                placeholder: 'Ask about rates, quotes, or approvals…',
                style: XfTokens.body.copyWith(
                  color: CupertinoColors.label.resolveFrom(context),
                ),
                placeholderStyle: XfTokens.body.copyWith(
                  color: CupertinoColors.placeholderText.resolveFrom(context),
                ),
                minLines: 1,
                maxLines: 6,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _submit(),
                padding: const EdgeInsets.symmetric(
                  horizontal: XfTokens.space3 + 2,
                  vertical: XfTokens.space2 + 4,
                ),
                decoration: null,
              ),
            ),
          ),
          const SizedBox(width: XfTokens.space1 + 2),
          AnimatedSwitcher(
            duration: XfTokens.motionFast,
            transitionBuilder: (child, anim) => ScaleTransition(
              scale: anim,
              child: FadeTransition(opacity: anim, child: child),
            ),
            child: canSend
                ? _SendButton(
                    key: const ValueKey('send'),
                    onPressed: _submit,
                  )
                : _IconButton(
                    key: const ValueKey('mic'),
                    icon: CupertinoIcons.mic_fill,
                    color: secondary,
                    enabled: widget.enabled,
                    onPressed: () => showVoiceRecordingSheet(context),
                  ),
          ),
        ],
      ),
    );
  }
}

class _IconButton extends StatelessWidget {
  const _IconButton({
    required this.icon,
    required this.color,
    required this.enabled,
    required this.onPressed,
    super.key,
  });

  final IconData icon;
  final Color color;
  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onPressed : null,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 40,
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: CupertinoColors.tertiarySystemFill.resolveFrom(context),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 20, color: color),
      ),
    );
  }
}

class _SendButton extends StatelessWidget {
  const _SendButton({required this.onPressed, super.key});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 40,
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: XfTokens.brandGradient(context),
          boxShadow: XfTokens.brandGlow(context),
        ),
        child: const Icon(
          CupertinoIcons.arrow_up,
          size: 20,
          color: CupertinoColors.white,
        ),
      ),
    );
  }
}
