import 'package:flutter/cupertino.dart';
import 'package:xframe_mobile/ui/components/xf_section_header.dart';
import 'package:xframe_mobile/ui/tokens.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  int _appearance = 0; // 0 system, 1 light, 2 dark
  bool _pushApprovals = true;
  bool _pushQuotes = true;
  bool _pushAgent = false;
  bool _hapticFeedback = true;
  bool _soundEffects = false;
  bool _streamingPreview = true;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text('Settings')),
      child: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.only(bottom: XfTokens.space8),
          children: [
            const XfSectionHeader(title: 'Appearance'),
            _Group(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    XfTokens.space4,
                    XfTokens.space3 + 2,
                    XfTokens.space4,
                    XfTokens.space3 + 2,
                  ),
                  child: CupertinoSlidingSegmentedControl<int>(
                    groupValue: _appearance,
                    onValueChanged: (v) =>
                        setState(() => _appearance = v ?? 0),
                    children: const {
                      0: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: XfTokens.space3,
                          vertical: 6,
                        ),
                        child: Text('System'),
                      ),
                      1: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: XfTokens.space3,
                          vertical: 6,
                        ),
                        child: Text('Light'),
                      ),
                      2: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: XfTokens.space3,
                          vertical: 6,
                        ),
                        child: Text('Dark'),
                      ),
                    },
                  ),
                ),
              ],
            ),
            const XfSectionHeader(title: 'Push notifications'),
            _Group(
              children: [
                _Toggle(
                  title: 'Approval requests',
                  subtitle: 'Quotes & tool calls awaiting your decision',
                  value: _pushApprovals,
                  onChanged: (v) => setState(() => _pushApprovals = v),
                ),
                _Toggle(
                  title: 'Quote updates',
                  subtitle: 'Status changes on quotes you submitted',
                  value: _pushQuotes,
                  onChanged: (v) => setState(() => _pushQuotes = v),
                ),
                _Toggle(
                  title: 'Agent messages',
                  subtitle: 'When the assistant replies in background',
                  value: _pushAgent,
                  onChanged: (v) => setState(() => _pushAgent = v),
                ),
              ],
            ),
            const XfSectionHeader(title: 'Interaction'),
            _Group(
              children: [
                _Toggle(
                  title: 'Haptic feedback',
                  value: _hapticFeedback,
                  onChanged: (v) => setState(() => _hapticFeedback = v),
                ),
                _Toggle(
                  title: 'Sound effects',
                  value: _soundEffects,
                  onChanged: (v) => setState(() => _soundEffects = v),
                ),
                _Toggle(
                  title: 'Streaming previews',
                  subtitle: 'Show partial agent responses as they arrive',
                  value: _streamingPreview,
                  onChanged: (v) => setState(() => _streamingPreview = v),
                ),
              ],
            ),
            const XfSectionHeader(title: 'About'),
            _Group(
              children: [
                _InfoRow(label: 'Version', value: '1.0.0 (prototype)'),
                _InfoRow(label: 'Build', value: '2026.05.19.1'),
                _InfoRow(label: 'API region', value: 'us-east-1'),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                XfTokens.space4,
                XfTokens.space5,
                XfTokens.space4,
                XfTokens.space2,
              ),
              child: Text(
                'These settings are stored locally on this prototype build.',
                textAlign: TextAlign.center,
                style: XfTokens.caption1.copyWith(
                  color: CupertinoColors.tertiaryLabel.resolveFrom(context),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Group extends StatelessWidget {
  const _Group({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: XfTokens.space4),
      decoration: BoxDecoration(
        color: CupertinoColors.secondarySystemBackground.resolveFrom(context),
        borderRadius: BorderRadius.circular(XfTokens.radiusLg),
        border: Border.all(
          color: CupertinoColors.separator.resolveFrom(context),
          width: XfTokens.hairline,
        ),
      ),
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            children[i],
            if (i < children.length - 1)
              Padding(
                padding: const EdgeInsets.only(left: XfTokens.space4),
                child: Container(
                  height: XfTokens.hairline,
                  color: CupertinoColors.separator.resolveFrom(context),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _Toggle extends StatelessWidget {
  const _Toggle({
    required this.title,
    required this.value,
    required this.onChanged,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: XfTokens.space4,
        vertical: XfTokens.space3 - 2,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: XfTokens.body.copyWith(
                    color: CupertinoColors.label.resolveFrom(context),
                  ),
                ),
                if (subtitle != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      subtitle!,
                      style: XfTokens.footnote.copyWith(
                        color: CupertinoColors.secondaryLabel
                            .resolveFrom(context),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          CupertinoSwitch(
            value: value,
            activeColor: XfTokens.brandPrimary.resolveFrom(context),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: XfTokens.space4,
        vertical: XfTokens.space3 - 2,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: XfTokens.body.copyWith(
                color: CupertinoColors.label.resolveFrom(context),
              ),
            ),
          ),
          Text(
            value,
            style: XfTokens.subhead.copyWith(
              color: CupertinoColors.secondaryLabel.resolveFrom(context),
            ),
          ),
        ],
      ),
    );
  }
}
