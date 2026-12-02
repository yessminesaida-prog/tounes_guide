class Destination {
  final String id;
  final String name;
  final String region;
  final String description;
  final String imagePath;
  final double latitude;
  final double longitude;
  bool isFavorite;

  Destination({
    required this.id,
    required this.name,
    required this.region,
    required this.description,
    required this.imagePath,
    required this.latitude,
    required this.longitude,
    this.isFavorite = false,
  });
}