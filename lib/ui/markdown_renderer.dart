import 'package:flutter/cupertino.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// Markdown for agent messages — raw HTML disabled (architecture §3.3).
class MarkdownRenderer extends StatelessWidget {
  const MarkdownRenderer({
    required this.data,
    this.styleSheet,
    super.key,
  });

  final String data;
  final MarkdownStyleSheet? styleSheet;

  @override
  Widget build(BuildContext context) {
    final labelColor = CupertinoDynamicColor.resolve(
      CupertinoColors.label,
      context,
    );

    final fill = CupertinoDynamicColor.resolve(
      CupertinoColors.tertiarySystemFill,
      context,
    );

    return MarkdownBody(
      data: data,
      selectable: true,
      softLineBreak: true,
      styleSheet: styleSheet ??
          MarkdownStyleSheet(
            p: XfTokens.body.copyWith(color: labelColor),
            code: XfTokens.monoBody.copyWith(
              color: labelColor,
              backgroundColor: fill,
            ),
            codeblockDecoration: BoxDecoration(
              color: fill,
              borderRadius: BorderRadius.circular(XfTokens.radiusSm),
            ),
          ),
    );
  }
}
