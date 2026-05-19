import 'package:flutter/cupertino.dart';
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

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isEmpty || !widget.enabled) return;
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

    return Container(
      padding: EdgeInsets.fromLTRB(
        XfTokens.space3,
        XfTokens.space2,
        XfTokens.space3,
        bottom + XfTokens.space2,
      ),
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
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: fill,
                borderRadius: BorderRadius.circular(XfTokens.radiusXl),
              ),
              child: CupertinoTextField(
                controller: _controller,
                enabled: widget.enabled,
                placeholder: 'Ask about rates, quotes, or approvals…',
                minLines: 1,
                maxLines: 6,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _submit(),
                padding: const EdgeInsets.symmetric(
                  horizontal: XfTokens.space4,
                  vertical: XfTokens.space2 + 2,
                ),
                decoration: null,
              ),
            ),
          ),
          const SizedBox(width: XfTokens.space2),
          CupertinoButton(
            padding: EdgeInsets.zero,
            minimumSize: const Size(40, 40),
            onPressed: widget.enabled ? _submit : null,
            child: Icon(
              CupertinoIcons.arrow_up_circle_fill,
              size: 36,
              color: widget.enabled
                  ? XfTokens.brandPrimary.resolveFrom(context)
                  : CupertinoColors.inactiveGray.resolveFrom(context),
            ),
          ),
        ],
      ),
    );
  }
}
