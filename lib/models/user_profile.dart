class UserProfile {
  final String id;
  final String name;
  final String email;
  final String avatarUrl;
  final String travelStyle;
  final String memberTier;
  final int tripsPlanned;
  final int countriesVisited;
  final int savedPlaces;

  UserProfile({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl = '',
    this.travelStyle = 'Solo Explorer',
    this.memberTier = 'New Explorer',
    this.tripsPlanned = 0,
    this.countriesVisited = 0,
    this.savedPlaces = 0,
  });

  UserProfile copyWith({
    String? id,
    String? name,
    String? email,
    String? avatarUrl,
    String? travelStyle,
    String? memberTier,
    int? tripsPlanned,
    int? countriesVisited,
    int? savedPlaces,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      travelStyle: travelStyle ?? this.travelStyle,
      memberTier: memberTier ?? this.memberTier,
      tripsPlanned: tripsPlanned ?? this.tripsPlanned,
      countriesVisited: countriesVisited ?? this.countriesVisited,
      savedPlaces: savedPlaces ?? this.savedPlaces,
    );
  }
}
