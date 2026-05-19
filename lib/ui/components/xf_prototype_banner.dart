import 'package:flutter/cupertino.dart';
import 'package:xframe_mobile/config/prototype_config.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// Subtle banner shown when running in UI prototype mode.
class XfPrototypeBanner extends StatelessWidget {
  const XfPrototypeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    if (!PrototypeConfig.isEnabled) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: XfTokens.space4,
        vertical: XfTokens.space2,
      ),
      color: XfTokens.brandSurface.resolveFrom(context),
      child: Row(
        children: [
          Icon(
            CupertinoIcons.sparkles,
            size: 14,
            color: XfTokens.brandPrimary.resolveFrom(context),
          ),
          const SizedBox(width: XfTokens.space2),
          Expanded(
            child: Text(
              'UI prototype — mock data, simulated streaming',
              style: XfTokens.caption1.copyWith(
                color: XfTokens.brandPrimary.resolveFrom(context),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
