import 'package:flutter/material.dart';
import '../../../data/models/product.dart';
import '../../../data/repositories/product_repository.dart';

class ProductViewModel extends ChangeNotifier {
  final ProductRepository _repository;

  ProductViewModel(this._repository);

  Product? _product;
  Product? get product => _product;

  int _selectedImageIndex = 0;
  int get selectedImageIndex => _selectedImageIndex;

  String _selectedSize = '';
  String get selectedSize => _selectedSize;

  String _selectedColor = '';
  String get selectedColor => _selectedColor;

  List<Product> _relatedProducts = [];
  List<Product> get relatedProducts => _relatedProducts;

  void loadProduct(String id) {
    _product = _repository.getById(id);
    if (_product != null) {
      _selectedSize = _product!.sizes.isNotEmpty ? _product!.sizes[1] : '';
      _selectedColor =
          _product!.colors.isNotEmpty ? _product!.colors[0].name : '';
      _relatedProducts = _repository.getRelated(id);
      _selectedImageIndex = 0;
    }
    notifyListeners();
  }

  void selectSize(String size) {
    _selectedSize = size;
    notifyListeners();
  }

  void selectColor(String color) {
    _selectedColor = color;
    notifyListeners();
  }

  void selectImage(int index) {
    _selectedImageIndex = index;
    notifyListeners();
  }
}
