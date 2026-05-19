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
    final agentFill = CupertinoDynamicColor.resolve(
      CupertinoColors.secondarySystemBackground,
      context,
    );
    final textColor = _isUser
        ? CupertinoColors.white
        : CupertinoDynamicColor.resolve(CupertinoColors.label, context);

    final bubbleRadius = BorderRadius.only(
      topLeft: const Radius.circular(XfTokens.radiusLg + 2),
      topRight: const Radius.circular(XfTokens.radiusLg + 2),
      bottomLeft: Radius.circular(
        _isUser ? XfTokens.radiusLg + 2 : XfTokens.radiusXs,
      ),
      bottomRight: Radius.circular(
        _isUser ? XfTokens.radiusXs : XfTokens.radiusLg + 2,
      ),
    );

    final decoration = BoxDecoration(
      gradient: _isUser ? XfTokens.brandGradient(context) : null,
      color: _isUser ? null : agentFill,
      borderRadius: bubbleRadius,
      border: _isUser
          ? null
          : Border.all(
              color: CupertinoColors.separator.resolveFrom(context),
              width: XfTokens.hairline,
            ),
      boxShadow: _isUser
          ? XfTokens.brandGlow(context)
          : null,
    );

    return Align(
      alignment: alignment,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.82,
        ),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: XfTokens.space1 + 2),
          padding: const EdgeInsets.symmetric(
            horizontal: XfTokens.space4,
            vertical: XfTokens.space3,
          ),
          decoration: decoration,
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
