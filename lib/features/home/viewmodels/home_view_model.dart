import 'package:flutter/material.dart';
import '../../../data/models/product.dart';
import '../../../data/repositories/product_repository.dart';

class HomeViewModel extends ChangeNotifier {
  final ProductRepository _repository;

  HomeViewModel(this._repository);

  List<Product> get products => _repository.getAll();
}
