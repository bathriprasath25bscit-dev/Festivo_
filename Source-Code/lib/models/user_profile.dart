/// Local user profile with editable display name and cultural preferences (no sign-in required).
class UserProfile {
  const UserProfile({
    this.displayName = 'Festivo Explorer',
    this.region = 'Tamil Nadu',
    this.preferredCategory = 'All',
  });

  final String displayName;
  final String region;
  final String preferredCategory;

  static const List<String> regionOptions = [
    'Tamil Nadu',
    'Sri Lanka',
    'Malaysia',
    'Singapore',
    'Global Diaspora',
  ];

  UserProfile copyWith({
    String? displayName,
    String? region,
    String? preferredCategory,
  }) {
    return UserProfile(
      displayName: displayName ?? this.displayName,
      region: region ?? this.region,
      preferredCategory: preferredCategory ?? this.preferredCategory,
    );
  }

  Map<String, Object?> toMap() => {
        'displayName': displayName,
        'region': region,
        'preferredCategory': preferredCategory,
      };

  factory UserProfile.fromMap(Map<String, Object?> map) => UserProfile(
        displayName: (map['displayName'] as String?) ?? 'Festivo Explorer',
        region: (map['region'] as String?) ?? 'Tamil Nadu',
        preferredCategory: (map['preferredCategory'] as String?) ?? 'All',
      );
}

