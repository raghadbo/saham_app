class UserProfile {
  final String name;
  final String phoneNumber;
  final String location;
  final String imageUrl;
  final int tripsCount;
  final double totalDistance;

  const UserProfile({
    required this.name,
    required this.phoneNumber,
    required this.location,
    required this.imageUrl,
    required this.tripsCount,
    required this.totalDistance,
  });
}
