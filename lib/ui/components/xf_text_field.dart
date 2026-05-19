import 'package:flutter/cupertino.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// A labelled Cupertino text field with focus ring + error state.
class XfTextField extends StatefulWidget {
  const XfTextField({
    required this.label,
    this.controller,
    this.placeholder,
    this.obscureText = false,
    this.keyboardType,
    this.autocorrect = true,
    this.errorText,
    this.onChanged,
    this.prefixIcon,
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
  final IconData? prefixIcon;

  @override
  State<XfTextField> createState() => _XfTextFieldState();
}

class _XfTextFieldState extends State<XfTextField> {
  final FocusNode _focusNode = FocusNode();
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_handleFocus);
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_handleFocus)
      ..dispose();
    super.dispose();
  }

  void _handleFocus() {
    if (_focused != _focusNode.hasFocus) {
      setState(() => _focused = _focusNode.hasFocus);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasError = widget.errorText != null;
    final brand = XfTokens.brandPrimary.resolveFrom(context);
    final errorColor = CupertinoColors.systemRed.resolveFrom(context);
    final secondary = CupertinoColors.secondaryLabel.resolveFrom(context);

    final ringColor = hasError
        ? errorColor
        : _focused
            ? brand
            : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: XfTokens.footnote.copyWith(
            color: _focused && !hasError ? brand : secondary,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.1,
          ),
        ),
        const SizedBox(height: XfTokens.space2),
        AnimatedContainer(
          duration: XfTokens.motionFast,
          curve: XfTokens.motionStandard,
          decoration: BoxDecoration(
            color: CupertinoDynamicColor.resolve(
              CupertinoColors.tertiarySystemFill,
              context,
            ),
            borderRadius: BorderRadius.circular(XfTokens.radiusMd),
            border: Border.all(
              color: ringColor ??
                  CupertinoColors.separator.resolveFrom(context),
              width: ringColor != null
                  ? XfTokens.borderThick
                  : XfTokens.hairline,
            ),
            boxShadow: _focused && !hasError
                ? [
                    BoxShadow(
                      color: brand.withOpacity(0.18),
                      blurRadius: 0,
                      spreadRadius: 3,
                    ),
                  ]
                : null,
          ),
          child: Row(
            children: [
              if (widget.prefixIcon != null) ...[
                const SizedBox(width: XfTokens.space3),
                Icon(
                  widget.prefixIcon,
                  size: 18,
                  color: secondary,
                ),
              ],
              Expanded(
                child: CupertinoTextField(
                  controller: widget.controller,
                  focusNode: _focusNode,
                  placeholder: widget.placeholder,
                  obscureText: widget.obscureText,
                  keyboardType: widget.keyboardType,
                  autocorrect: widget.autocorrect,
                  style: XfTokens.body.copyWith(
                    color: CupertinoColors.label.resolveFrom(context),
                  ),
                  placeholderStyle: XfTokens.body.copyWith(
                    color: CupertinoColors.placeholderText.resolveFrom(context),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: XfTokens.space3,
                    vertical: XfTokens.space3 + 2,
                  ),
                  decoration: null,
                  onChanged: widget.onChanged,
                ),
              ),
            ],
          ),
        ),
        AnimatedCrossFade(
          duration: XfTokens.motionFast,
          firstChild: const SizedBox(width: double.infinity),
          secondChild: Padding(
            padding: const EdgeInsets.only(top: XfTokens.space2),
            child: Row(
              children: [
                Icon(
                  CupertinoIcons.exclamationmark_circle_fill,
                  size: 13,
                  color: errorColor,
                ),
                const SizedBox(width: XfTokens.space1 + 2),
                Flexible(
                  child: Text(
                    widget.errorText ?? '',
                    style: XfTokens.footnote.copyWith(color: errorColor),
                  ),
                ),
              ],
            ),
          ),
          crossFadeState: hasError
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
        ),
      ],
    );
  }
}
