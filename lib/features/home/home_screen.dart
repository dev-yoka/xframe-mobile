import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:xframe_mobile/auth/auth_controller.dart';
import 'package:xframe_mobile/ui/components/xf_button.dart';
import 'package:xframe_mobile/ui/components/xf_card.dart';
import 'package:xframe_mobile/ui/components/xf_list_tile.dart';
import 'package:xframe_mobile/ui/components/xf_states.dart';
import 'package:xframe_mobile/ui/components/xf_text_field.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// Phase 1 placeholder home. Doubles as a visual reference for the design
/// system — every reviewer should be able to open this screen and audit
/// the type scale, colors, and components in light + dark mode.
///
/// Replaced in Phase 4 with the real Conversation List screen.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CupertinoPageScaffold(
      child: CustomScrollView(
        slivers: [
          CupertinoSliverNavigationBar(
            largeTitle: const Text('xFRAME'),
            trailing: kDebugMode
                ? CupertinoButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      ref.read(authControllerProvider.notifier).signOut();
                    },
                    child: const Text('Log out'),
                  )
                : null,
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: XfTokens.space4),
            sliver: SliverList(
              delegate: SliverChildListDelegate.fixed([
                const _SectionHeader('Type scale'),
                const _TypeSpecimen(
                    label: 'Large Title', style: XfTokens.largeTitle),
                const _TypeSpecimen(label: 'Title 1', style: XfTokens.title1),
                const _TypeSpecimen(label: 'Title 2', style: XfTokens.title2),
                const _TypeSpecimen(label: 'Title 3', style: XfTokens.title3),
                const _TypeSpecimen(
                    label: 'Headline', style: XfTokens.headline),
                const _TypeSpecimen(label: 'Body', style: XfTokens.body),
                const _TypeSpecimen(label: 'Callout', style: XfTokens.callout),
                const _TypeSpecimen(label: 'Subhead', style: XfTokens.subhead),
                const _TypeSpecimen(
                    label: 'Footnote', style: XfTokens.footnote),
                const _TypeSpecimen(
                    label: 'Caption 1', style: XfTokens.caption1),
                const _TypeSpecimen(
                    label: 'Caption 2', style: XfTokens.caption2),
                const _TypeSpecimen(
                  label: 'Mono (money)',
                  style: XfTokens.monoBody,
                  sampleText: '12,345.678901',
                ),
                const SizedBox(height: XfTokens.space6),
                const _SectionHeader('Financial colors'),
                _ColorSwatchRow(
                  swatches: [
                    _Swatch('Revenue +', XfTokens.revenuePositive),
                    _Swatch('Revenue -', XfTokens.revenueNegative),
                    _Swatch('Warning', XfTokens.warning),
                  ],
                ),
                _ColorSwatchRow(
                  swatches: [
                    _Swatch('Pending', XfTokens.approvalPending),
                    _Swatch('Approved', XfTokens.approvalApproved),
                    _Swatch('Rejected', XfTokens.approvalRejected),
                  ],
                ),
                const SizedBox(height: XfTokens.space6),
                const _SectionHeader('Buttons'),
                _ButtonsDemo(),
                const SizedBox(height: XfTokens.space6),
                const _SectionHeader('Cards'),
                _CardsDemo(),
                const SizedBox(height: XfTokens.space6),
                const _SectionHeader('Inputs'),
                _InputsDemo(),
                const SizedBox(height: XfTokens.space6),
                const _SectionHeader('List rows'),
                _ListTilesDemo(),
                const SizedBox(height: XfTokens.space6),
                const _SectionHeader('States'),
                const XfLoadingIndicator(label: 'Loading…'),
                const SizedBox(height: XfTokens.space5),
                const XfEmptyState(
                  title: 'No conversations yet',
                  description: 'Start one by tapping the compose button above.',
                  icon: CupertinoIcons.chat_bubble_2,
                ),
                const SizedBox(height: XfTokens.space5),
                XfErrorView(
                  message: 'Could not load. Check your connection.',
                  onRetry: () {},
                ),
                const SizedBox(height: XfTokens.space10),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: XfTokens.space5,
        bottom: XfTokens.space3,
      ),
      child: Text(
        title.toUpperCase(),
        style: XfTokens.caption2.copyWith(
          color: CupertinoDynamicColor.resolve(
            CupertinoColors.secondaryLabel,
            context,
          ),
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

class _TypeSpecimen extends StatelessWidget {
  const _TypeSpecimen({
    required this.label,
    required this.style,
    this.sampleText = 'The quick brown fox',
  });

  final String label;
  final TextStyle style;
  final String sampleText;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: XfTokens.space2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: XfTokens.caption1.copyWith(
                color: CupertinoDynamicColor.resolve(
                  CupertinoColors.secondaryLabel,
                  context,
                ),
              ),
            ),
          ),
          Expanded(child: Text(sampleText, style: style)),
        ],
      ),
    );
  }
}

class _Swatch {
  const _Swatch(this.label, this.color);
  final String label;
  final CupertinoDynamicColor color;
}

class _ColorSwatchRow extends StatelessWidget {
  const _ColorSwatchRow({required this.swatches});
  final List<_Swatch> swatches;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: XfTokens.space2),
      child: Row(
        children: [
          for (final s in swatches)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(right: XfTokens.space2),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 40,
                      decoration: BoxDecoration(
                        color: s.color.resolveFrom(context),
                        borderRadius: BorderRadius.circular(XfTokens.radiusSm),
                      ),
                    ),
                    const SizedBox(height: XfTokens.space1),
                    Text(s.label, style: XfTokens.caption1),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ButtonsDemo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: XfTokens.space3,
      runSpacing: XfTokens.space3,
      children: [
        XfButton(label: 'Primary', onPressed: () {}),
        XfButton(
          label: 'Secondary',
          onPressed: () {},
          variant: XfButtonVariant.secondary,
        ),
        XfButton(
          label: 'Destructive',
          onPressed: () {},
          variant: XfButtonVariant.destructive,
        ),
        const XfButton(label: 'Disabled', onPressed: null),
        XfButton(label: 'Loading', onPressed: () {}, loading: true),
      ],
    );
  }
}

class _CardsDemo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        XfCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'PR-2026-042',
                style: XfTokens.headline,
              ),
              const SizedBox(height: XfTokens.space1),
              Text(
                'Draft · Sales Rep · 5 corridors',
                style: XfTokens.footnote.copyWith(
                  color: CupertinoDynamicColor.resolve(
                    CupertinoColors.secondaryLabel,
                    context,
                  ),
                ),
              ),
              const SizedBox(height: XfTokens.space3),
              Row(
                children: [
                  Text(
                    '12,345.68',
                    style: XfTokens.monoBody.copyWith(
                      color: XfTokens.revenuePositive.resolveFrom(context),
                    ),
                  ),
                  const SizedBox(width: XfTokens.space2),
                  Text(
                    'USD yearly revenue',
                    style: XfTokens.caption1.copyWith(
                      color: CupertinoDynamicColor.resolve(
                        CupertinoColors.secondaryLabel,
                        context,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InputsDemo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const XfTextField(
          label: 'Email',
          placeholder: 'name@example.com',
          keyboardType: TextInputType.emailAddress,
          autocorrect: false,
        ),
        const SizedBox(height: XfTokens.space3),
        const XfTextField(
          label: 'Password',
          placeholder: '••••••••',
          obscureText: true,
          autocorrect: false,
        ),
        const SizedBox(height: XfTokens.space3),
        const XfTextField(
          label: 'With error',
          placeholder: 'Try anything',
          errorText: 'This field is required.',
        ),
      ],
    );
  }
}

class _ListTilesDemo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return XfCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          XfListTile(
            title: 'PR-2026-042',
            subtitle: 'Draft · 5 corridors',
            leading: const Icon(CupertinoIcons.doc_text),
            trailing: const Icon(
              CupertinoIcons.chevron_right,
              size: 16,
              color: CupertinoColors.tertiaryLabel,
            ),
            onTap: () {},
          ),
          Container(
            height: XfTokens.hairline,
            color: CupertinoColors.separator.resolveFrom(context),
          ),
          XfListTile(
            title: 'PR-2026-041',
            subtitle: 'Awaiting approval · 12 corridors',
            leading: const Icon(CupertinoIcons.doc_text),
            trailing: const Icon(
              CupertinoIcons.chevron_right,
              size: 16,
              color: CupertinoColors.tertiaryLabel,
            ),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
