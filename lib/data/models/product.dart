class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final List<String> imageUrls;
  final List<String> sizes;
  final List<ProductColor> colors;
  final String material;
  final bool isNew;
  final double rating;
  final int reviewCount;
  final String category;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    this.imageUrls = const [],
    this.sizes = const ['P', 'M', 'G', 'GG', 'XGG'],
    this.colors = const [],
    this.material = '',
    this.isNew = false,
    this.rating = 5.0,
    this.reviewCount = 0,
    this.category = '',
  });
}

class ProductColor {
  final String name;
  final int colorValue;

  const ProductColor({required this.name, required this.colorValue});
}
