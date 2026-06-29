class Product {
  final String title;
  final String detailsTitle;
  final String price;
  final String imagePath;
  final String description;
  final List<String> sizeOptions;
  final List<String> galleryImages;
  bool isFavorite;

  Product({
    required this.title,
    required this.detailsTitle,
    required this.price,
    required this.imagePath,
    required this.description,
    required this.sizeOptions,
    required this.galleryImages,
    required this.isFavorite,
  });
}
