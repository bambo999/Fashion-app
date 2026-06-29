import 'package:lumiere_fashion_app/features/discover_now/models/product.dart';

final List<Product> productCatalog = [
  Product(
    title: "Men' Pullover Hoodie",
    detailsTitle: "Men's Fleece\nPullover Hoodie",
    price: "€97",
    imagePath: 'assets/images/hoodie.png',
    description:
        "Celebrate the power and simplicity of the Swoosh. This warm, brushed fleece hoodie is made with some extra room through the shoulders, chest and body for easy comfort and laid-back, nostalgic style.",
    sizeOptions: ["XS", "S", "M", "L", "XL", "XXL", "3XL"],
    galleryImages: [
      'assets/images/hoodie_side.png',
      'assets/images/hoodie.png',
      'assets/images/hoodie_back.png',
      'assets/images/hoodie_side.png',
      'assets/images/hoodie.png',
    ],
    isFavorite: false,
  ),
  Product(
    title: "Men's Sport Jersey",
    detailsTitle: "Men's Sport\nJersey",
    price: "€68",
    imagePath: 'assets/images/jersey.png',
    description:
        "Engineered for high performance and styled for the streets. This breathable, sweat-wicking sport jersey offers a loose fit and distinct retro athletics branding.",
    sizeOptions: ["S", "M", "L", "XL", "XXL"],
    galleryImages: [
      'assets/images/jersey_side.png',
      'assets/images/jersey.png',
      'assets/images/jersey_back.png',
      'assets/images/jersey_side.png',
      'assets/images/jersey.png',
    ],
    isFavorite: false,
  ),
  Product(
    title: "Yoga Crewneck Sweatshirt",
    detailsTitle: "Yoga Crewneck\nSweatshirt",
    price: "€42",
    imagePath: 'assets/images/sweatshirt.png',
    description:
        "Find your flow in ultimate comfort. Made with soft, stretchy material, this lightweight crewneck sweatshirt keeps you cozy during warmups and cool-downs.",
    sizeOptions: ["XS", "S", "M", "L", "XL"],
    galleryImages: [
      'assets/images/sweatshirt_side.png',
      'assets/images/sweatshirt.png',
      'assets/images/sweatshirt_back.png',
      'assets/images/sweatshirt_side.png',
      'assets/images/sweatshirt.png',
    ],
    isFavorite: false,
  ),
  Product(
    title: "Men's Knit Fairway Cardigan",
    detailsTitle: "Men's Knit\nFairway Cardigan",
    price: "€94",
    imagePath: 'assets/images/cardigan.png',
    description:
        "Crafted from premium knit fabric, this vintage-inspired cardigan offers a classic silhouette, clean button closures, and textured details perfect for layering.",
    sizeOptions: ["S", "M", "L", "XL", "XXL", "3XL"],
    galleryImages: [
      'assets/images/cardigan_side.png',
      'assets/images/cardigan.png',
      'assets/images/cardigan_back.png',
      'assets/images/cardigan_side.png',
      'assets/images/cardigan.png',
    ],
    isFavorite: true,
  ),
];
