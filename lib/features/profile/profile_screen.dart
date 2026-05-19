import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:xframe_mobile/auth/auth_controller.dart';
import 'package:xframe_mobile/prototype/fixtures/profile_fixtures.dart';
import 'package:xframe_mobile/ui/components/xf_section_header.dart';
import 'package:xframe_mobile/ui/tokens.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ProfileFixtures.current;

    return CupertinoPageScaffold(
      child: CustomScrollView(
        slivers: [
          const CupertinoSliverNavigationBar(largeTitle: Text('Profile')),
          SliverToBoxAdapter(child: _ProfileHeader(profile: profile)),
          const SliverToBoxAdapter(
            child: XfSectionHeader(title: 'Account'),
          ),
          SliverToBoxAdapter(
            child: _Group(
              children: [
                _Row(
                  icon: CupertinoIcons.bell_fill,
                  iconTint: CupertinoColors.systemRed,
                  title: 'Notifications',
                  trailing: const _UnreadDot(),
                  onTap: () => context.push('/notifications'),
                ),
                _Row(
                  icon: CupertinoIcons.settings_solid,
                  iconTint: CupertinoColors.systemGrey,
                  title: 'Settings',
                  onTap: () => context.push('/settings'),
                ),
                _Row(
                  icon: CupertinoIcons.lock_shield_fill,
                  iconTint: CupertinoColors.systemBlue,
                  title: 'Security & sign-in',
                  onTap: () => _comingSoon(context, 'Security'),
                ),
              ],
            ),
          ),
          const SliverToBoxAdapter(
            child: XfSectionHeader(title: 'Workspace'),
          ),
          SliverToBoxAdapter(
            child: _Group(
              children: [
                _Row(
                  icon: CupertinoIcons.building_2_fill,
                  iconTint: CupertinoColors.systemIndigo,
                  title: 'Organization',
                  subtitle: profile.organization,
                  onTap: () => _comingSoon(context, 'Organization'),
                ),
                _Row(
                  icon: CupertinoIcons.globe,
                  iconTint: CupertinoColors.systemTeal,
                  title: 'Region & timezone',
                  subtitle: profile.timezone,
                  onTap: () => _comingSoon(context, 'Region'),
                ),
              ],
            ),
          ),
          const SliverToBoxAdapter(
            child: XfSectionHeader(title: 'Support'),
          ),
          SliverToBoxAdapter(
            child: _Group(
              children: [
                _Row(
                  icon: CupertinoIcons.question_circle_fill,
                  iconTint: CupertinoColors.systemBlue,
                  title: 'Help center',
                  onTap: () => _comingSoon(context, 'Help'),
                ),
                _Row(
                  icon: CupertinoIcons.chat_bubble_text_fill,
                  iconTint: CupertinoColors.systemGreen,
                  title: 'Send feedback',
                  onTap: () => _comingSoon(context, 'Feedback'),
                ),
              ],
            ),
          ),
          const SliverToBoxAdapter(
            child: XfSectionHeader(title: 'Developer'),
          ),
          SliverToBoxAdapter(
            child: _Group(
              children: [
                _Row(
                  icon: CupertinoIcons.wand_stars,
                  iconTint: CupertinoColors.systemPurple,
                  title: 'Prototype hub',
                  subtitle: 'Preview screens & flows',
                  onTap: () => context.push('/developer'),
                ),
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                XfTokens.space4,
                XfTokens.space5,
                XfTokens.space4,
                XfTokens.space2,
              ),
              child: _SignOutButton(
                onPressed: () => _confirmSignOut(context, ref),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(
                top: XfTokens.space5,
                bottom: XfTokens.space8,
              ),
              child: Center(
                child: Text(
                  'xFRAME · v1.0.0 prototype',
                  style: XfTokens.caption1.copyWith(
                    color:
                        CupertinoColors.tertiaryLabel.resolveFrom(context),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _comingSoon(BuildContext context, String name) {
    showCupertinoDialog<void>(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: Text(name),
        content: Padding(
          padding: const EdgeInsets.only(top: XfTokens.space2),
          child: Text('$name screen is part of a later phase.'),
        ),
        actions: [
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _confirmSignOut(BuildContext context, WidgetRef ref) {
    showCupertinoDialog<void>(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: const Text('Sign out?'),
        content: const Padding(
          padding: EdgeInsets.only(top: XfTokens.space2),
          child: Text('You can sign back in anytime.'),
        ),
        actions: [
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {
              Navigator.of(ctx).pop();
              ref.read(authControllerProvider.notifier).signOut();
            },
            child: const Text('Sign out'),
          ),
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({required this.profile});

  final Profile profile;

  @override
  Widget build(BuildContext context) {
    final label = CupertinoColors.label.resolveFrom(context);
    final secondary = CupertinoColors.secondaryLabel.resolveFrom(context);

    return Container(
      margin: const EdgeInsets.fromLTRB(
        XfTokens.space4,
        XfTokens.space2,
        XfTokens.space4,
        XfTokens.space2,
      ),
      padding: const EdgeInsets.all(XfTokens.space4 + 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(XfTokens.radiusXl),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            XfTokens.brand500.withOpacity(0.92),
            XfTokens.accent500.withOpacity(0.92),
          ],
        ),
        boxShadow: XfTokens.brandGlow(context),
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: CupertinoColors.white.withOpacity(0.18),
              shape: BoxShape.circle,
              border: Border.all(
                color: CupertinoColors.white.withOpacity(0.35),
                width: 1.5,
              ),
            ),
            child: Text(
              profile.initials,
              style: XfTokens.title2.copyWith(
                color: CupertinoColors.white,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: XfTokens.space3 + 2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  profile.name,
                  style: XfTokens.title3.copyWith(
                    color: CupertinoColors.white,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  profile.role,
                  style: XfTokens.subhead.copyWith(
                    color: CupertinoColors.white.withOpacity(0.85),
                  ),
                ),
                const SizedBox(height: XfTokens.space1),
                Text(
                  profile.email,
                  style: XfTokens.caption1.copyWith(
                    color: CupertinoColors.white.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
        ],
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
                padding: const EdgeInsets.only(left: 56),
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

class _Row extends StatelessWidget {
  const _Row({
    required this.icon,
    required this.iconTint,
    required this.title,
    required this.onTap,
    this.subtitle,
    this.trailing,
  });

  final IconData icon;
  final Color iconTint;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: XfTokens.space4,
          vertical: XfTokens.space3 - 1,
        ),
        child: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: iconTint,
                borderRadius: BorderRadius.circular(XfTokens.radiusSm - 1),
              ),
              child: Icon(icon, size: 16, color: CupertinoColors.white),
            ),
            const SizedBox(width: XfTokens.space3),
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
                      padding: const EdgeInsets.only(top: 1),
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
            if (trailing != null) ...[
              trailing!,
              const SizedBox(width: XfTokens.space2),
            ],
            Icon(
              CupertinoIcons.chevron_forward,
              size: 14,
              color: CupertinoColors.tertiaryLabel.resolveFrom(context),
            ),
          ],
        ),
      ),
    );
  }
}

class _UnreadDot extends StatelessWidget {
  const _UnreadDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: CupertinoColors.systemRed.resolveFrom(context),
        shape: BoxShape.circle,
      ),
    );
  }
}

class _SignOutButton extends StatelessWidget {
  const _SignOutButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final red = CupertinoColors.systemRed.resolveFrom(context);
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onPressed,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: XfTokens.space3 + 2),
        decoration: BoxDecoration(
          color: red.withOpacity(0.1),
          borderRadius: BorderRadius.circular(XfTokens.radiusMd),
          border: Border.all(color: red.withOpacity(0.25)),
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(CupertinoIcons.square_arrow_right, size: 18, color: red),
            const SizedBox(width: XfTokens.space2),
            Text(
              'Sign out',
              style: XfTokens.headline.copyWith(color: red),
            ),
          ],
        ),
      ),
    );
  }
}
