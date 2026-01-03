class Item {
  final String name;
  final String shortDescription;
  final String longDescription;
  final String imagePath;
  final String detailedImagePath;
  bool isFavorite;

  Item({
    required this.name,
    required this.shortDescription,
    required this.longDescription,
    required this.imagePath,
    required this.detailedImagePath,
    this.isFavorite = false,
  });
}