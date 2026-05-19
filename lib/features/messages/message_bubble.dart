import 'package:flutter/cupertino.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:xframe_mobile/api/generated/xframe_agent/models.dart';
import 'package:xframe_mobile/ui/markdown_renderer.dart';
import 'package:xframe_mobile/ui/tokens.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble({
    required this.message,
    super.key,
  });

  final AgentMessage message;

  bool get _isUser => message.role == 'user';

  @override
  Widget build(BuildContext context) {
    final alignment =
        _isUser ? Alignment.centerRight : Alignment.centerLeft;
    final fill = _isUser
        ? XfTokens.brandPrimary.resolveFrom(context)
        : CupertinoDynamicColor.resolve(
            CupertinoColors.tertiarySystemFill,
            context,
          );
    final textColor = _isUser
        ? CupertinoColors.white
        : CupertinoDynamicColor.resolve(CupertinoColors.label, context);

    return Align(
      alignment: alignment,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.82,
        ),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: XfTokens.space1),
          padding: const EdgeInsets.symmetric(
            horizontal: XfTokens.space3,
            vertical: XfTokens.space2,
          ),
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(XfTokens.radiusLg),
              topRight: const Radius.circular(XfTokens.radiusLg),
              bottomLeft: Radius.circular(
                _isUser ? XfTokens.radiusSm : XfTokens.radiusLg,
              ),
              bottomRight: Radius.circular(
                _isUser ? XfTokens.radiusLg : XfTokens.radiusSm,
              ),
            ),
          ),
          child: _isUser
              ? Text(
                  message.plainText,
                  style: XfTokens.body.copyWith(color: textColor),
                )
              : MarkdownRenderer(
                  data: message.plainText,
                  styleSheet: MarkdownStyleSheet(
                    p: XfTokens.body.copyWith(color: textColor),
                  ),
                ),
        ),
      ),
    );
  }
}
