import '../models/product.dart';

class ProductRepository {
  static const List<Product> _products = [
    Product(
      id: '1',
      name: 'Camiseta Architectural',
      description:
          'Confeccionada em 100% algodão orgânico de fibra longa. Este crewneck de grammagem pesada possui um caimento estruturado que mantém sua forma lavagem após lavagem. Um básico essencial para o guarda-roupa moderno.',
      price: 129.90,
      imageUrl:
          'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=800&q=80',
      imageUrls: [
        'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=800&q=80',
        'https://images.unsplash.com/photo-1583743814966-8936f5b7be1a?w=800&q=80',
        'https://images.unsplash.com/photo-1618354691373-d851c5c3a990?w=800&q=80',
        'https://images.unsplash.com/photo-1562157873-818bc0726f68?w=800&q=80',
      ],
      sizes: ['P', 'M', 'G', 'GG', 'XGG'],
      colors: [
        ProductColor(name: 'Branco Óptico', colorValue: 0xFFF5F5F5),
        ProductColor(name: 'Preto', colorValue: 0xFF1A1A1A),
        ProductColor(name: 'Cinza Pedra', colorValue: 0xFF9E9E9E),
        ProductColor(name: 'Verde Oliva', colorValue: 0xFF6B7A3E),
      ],
      material: 'Heavyweight Algodão',
      isNew: true,
      rating: 4.8,
      reviewCount: 124,
      category: 'Camisetas',
    ),
    Product(
      id: '2',
      name: 'Midnight Essential',
      description:
          'Uma peça essencial em algodão orgânico premium. Silhueta oversized com acabamento impecável, perfeita para composições minimalistas e contemporâneas.',
      price: 109.90,
      imageUrl:
          'https://images.unsplash.com/photo-1503341504253-dff4815485f1?w=800&q=80',
      imageUrls: [
        'https://images.unsplash.com/photo-1503341504253-dff4815485f1?w=800&q=80',
        'https://images.unsplash.com/photo-1571945153237-4929e783af4a?w=800&q=80',
        'https://images.unsplash.com/photo-1576566588028-4147f3842f27?w=800&q=80',
      ],
      sizes: ['P', 'M', 'G', 'GG'],
      colors: [
        ProductColor(name: 'Preto Obsidiano', colorValue: 0xFF1A1A1A),
        ProductColor(name: 'Azul Meia-Noite', colorValue: 0xFF1E3A5F),
      ],
      material: 'Algodão Orgânico',
      isNew: false,
      rating: 4.9,
      reviewCount: 89,
      category: 'Camisetas',
    ),
    Product(
      id: '3',
      name: 'Structured Box Tee',
      description:
          'Corte boxy com ombros estruturados e tecido de alta gramatura. A camiseta que define o minimalismo contemporâneo com sua silhueta angular e caimento perfeito.',
      price: 149.90,
      imageUrl:
          'https://images.unsplash.com/photo-1554568218-0f1715e72254?w=800&q=80',
      imageUrls: [
        'https://images.unsplash.com/photo-1554568218-0f1715e72254?w=800&q=80',
        'https://images.unsplash.com/photo-1598033129183-c4f50c736f10?w=800&q=80',
        'https://images.unsplash.com/photo-1593030761757-71fae45fa0e7?w=800&q=80',
      ],
      sizes: ['P', 'M', 'G', 'GG', 'XGG'],
      colors: [
        ProductColor(name: 'Verde Oliva Vintage', colorValue: 0xFF6B7A3E),
        ProductColor(name: 'Areia', colorValue: 0xFFD4B896),
        ProductColor(name: 'Branco', colorValue: 0xFFF5F5F5),
      ],
      material: 'Jersey Macio',
      isNew: false,
      rating: 4.7,
      reviewCount: 56,
      category: 'Camisetas',
    ),
    Product(
      id: '4',
      name: 'Desert Oversize',
      description:
          'Silhueta oversized inspirada no deserto, confeccionada em algodão escovado premium. Um statement piece que combina conforto máximo com estilo editorial.',
      price: 179.90,
      imageUrl:
          'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=800&q=80',
      imageUrls: [
        'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=800&q=80',
        'https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?w=800&q=80',
        'https://images.unsplash.com/photo-1607345366928-199ea26cfe3e?w=800&q=80',
      ],
      sizes: ['P', 'M', 'G', 'GG', 'XGG'],
      colors: [
        ProductColor(name: 'Areia', colorValue: 0xFFD4B896),
        ProductColor(name: 'Caramelo', colorValue: 0xFFB87333),
      ],
      material: 'Algodão Escovado',
      isNew: true,
      rating: 4.9,
      reviewCount: 42,
      category: 'Camisetas',
    ),
    Product(
      id: '5',
      name: 'Studio Marl Tee',
      description:
          'Textura marl característica com toque ultra-macio. Perfeita para o dia a dia com um visual casual e sofisticado. O clássico reinventado com acabamento premium.',
      price: 99.90,
      imageUrl:
          'https://images.unsplash.com/photo-1609505848912-b7c3b8b4beda?w=800&q=80',
      imageUrls: [
        'https://images.unsplash.com/photo-1609505848912-b7c3b8b4beda?w=800&q=80',
        'https://images.unsplash.com/photo-1527719327859-c6ce80353573?w=800&q=80',
      ],
      sizes: ['P', 'M', 'G', 'GG'],
      colors: [
        ProductColor(name: 'Cinza Heather', colorValue: 0xFFB0B0B0),
        ProductColor(name: 'Branco Giz', colorValue: 0xFFF0F0F0),
        ProductColor(name: 'Preto Mescla', colorValue: 0xFF3A3A3A),
      ],
      material: 'Jersey Macio',
      isNew: false,
      rating: 4.6,
      reviewCount: 203,
      category: 'Camisetas',
    ),
    Product(
      id: '6',
      name: 'Core Foundation',
      description:
          'O essencial em Pima Cotton premium. Tecido de altíssima qualidade com toque sedoso e durabilidade excepcional. A base perfeita para qualquer look.',
      price: 89.90,
      imageUrl:
          'https://images.unsplash.com/photo-1622445275576-721325763afe?w=800&q=80',
      imageUrls: [
        'https://images.unsplash.com/photo-1622445275576-721325763afe?w=800&q=80',
        'https://images.unsplash.com/photo-1559582930-b7ad4f78df22?w=800&q=80',
        'https://images.unsplash.com/photo-1581655353564-df123a1eb820?w=800&q=80',
      ],
      sizes: ['P', 'M', 'G', 'GG', 'XGG'],
      colors: [
        ProductColor(name: 'Azul Marinho', colorValue: 0xFF1E3A5F),
        ProductColor(name: 'Branco', colorValue: 0xFFF5F5F5),
        ProductColor(name: 'Preto', colorValue: 0xFF1A1A1A),
        ProductColor(name: 'Cinza', colorValue: 0xFF9E9E9E),
      ],
      material: 'Pima Cotton',
      isNew: false,
      rating: 4.8,
      reviewCount: 317,
      category: 'Camisetas',
    ),
  ];

  List<Product> getAll() => List.unmodifiable(_products);

  Product? getById(String id) {
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  List<Product> getRelated(String productId) {
    return _products.where((p) => p.id != productId).take(3).toList();
  }
}
