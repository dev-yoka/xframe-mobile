import 'package:flutter/cupertino.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// A labelled Cupertino text field with error state.
class XfTextField extends StatelessWidget {
  const XfTextField({
    required this.label,
    this.controller,
    this.placeholder,
    this.obscureText = false,
    this.keyboardType,
    this.autocorrect = true,
    this.errorText,
    this.onChanged,
    super.key,
  });

  final String label;
  final TextEditingController? controller;
  final String? placeholder;
  final bool obscureText;
  final TextInputType? keyboardType;
  final bool autocorrect;
  final String? errorText;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: XfTokens.footnote.copyWith(
            color: CupertinoDynamicColor.resolve(
              CupertinoColors.secondaryLabel,
              context,
            ),
          ),
        ),
        const SizedBox(height: XfTokens.space1),
        CupertinoTextField(
          controller: controller,
          placeholder: placeholder,
          obscureText: obscureText,
          keyboardType: keyboardType,
          autocorrect: autocorrect,
          padding: const EdgeInsets.symmetric(
            horizontal: XfTokens.space3,
            vertical: XfTokens.space3,
          ),
          decoration: BoxDecoration(
            color: CupertinoDynamicColor.resolve(
              CupertinoColors.tertiarySystemFill,
              context,
            ),
            borderRadius: BorderRadius.circular(XfTokens.radiusMd),
            border: errorText != null
                ? Border.all(
                    color: CupertinoColors.systemRed.resolveFrom(context),
                  )
                : null,
          ),
          onChanged: onChanged,
        ),
        if (errorText != null) ...[
          const SizedBox(height: XfTokens.space1),
          Text(
            errorText!,
            style: XfTokens.footnote.copyWith(
              color: CupertinoColors.systemRed.resolveFrom(context),
            ),
          ),
        ],
      ],
    );
  }
}
