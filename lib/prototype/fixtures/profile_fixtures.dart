/// Profile fixtures for the prototype's account screen.
class ProfileFixtures {
  ProfileFixtures._();

  static const Profile current = Profile(
    name: 'Alex Morgan',
    role: 'Regional Lead · LATAM Pricing',
    email: 'alex.morgan@priceframe.example',
    initials: 'AM',
    organization: 'PriceFRAME · LATAM Desk',
    timezone: 'America/Mexico_City',
    avatarSeed: 'Alex Morgan',
  );

  static const List<NotificationFixture> notifications = [
    NotificationFixture(
      id: 'N-1',
      title: 'Approval requested',
      body: 'Q-1042 needs your approval — spread 92 bps.',
      timeAgo: '14 min',
      icon: 'shield',
      unread: true,
    ),
    NotificationFixture(
      id: 'N-2',
      title: 'Tool call from xFRAME Agent',
      body: 'Agent proposes adjusting PHP→USD spread to 70 bps.',
      timeAgo: '38 min',
      icon: 'sparkles',
      unread: true,
    ),
    NotificationFixture(
      id: 'N-3',
      title: 'Quote approved',
      body: 'Q-1038 EUR→GBP approved by you.',
      timeAgo: 'Yesterday',
      icon: 'check',
      unread: false,
    ),
    NotificationFixture(
      id: 'N-4',
      title: 'Policy update',
      body: 'LATAM corridor max spread temporarily +10 bps.',
      timeAgo: 'Yesterday',
      icon: 'doc',
      unread: false,
    ),
    NotificationFixture(
      id: 'N-5',
      title: 'Welcome to xFRAME',
      body: 'Tour the agent, quotes, and approvals — anytime from Profile.',
      timeAgo: 'Mon',
      icon: 'star',
      unread: false,
    ),
  ];
}

class Profile {
  const Profile({
    required this.name,
    required this.role,
    required this.email,
    required this.initials,
    required this.organization,
    required this.timezone,
    required this.avatarSeed,
  });

  final String name;
  final String role;
  final String email;
  final String initials;
  final String organization;
  final String timezone;
  final String avatarSeed;
}

class NotificationFixture {
  const NotificationFixture({
    required this.id,
    required this.title,
    required this.body,
    required this.timeAgo,
    required this.icon,
    required this.unread,
  });

  final String id;
  final String title;
  final String body;
  final String timeAgo;
  final String icon;
  final bool unread;
}
