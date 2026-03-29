import 'package:get_it/get_it.dart';
import '../../data/repositories/product_repository.dart';
import '../../features/cart/viewmodels/cart_view_model.dart';
import '../../features/home/viewmodels/home_view_model.dart';
import '../../features/product/viewmodels/product_view_model.dart';

final GetIt sl = GetIt.instance;

void setupServiceLocator() {
  sl.registerLazySingleton<ProductRepository>(() => ProductRepository());
  sl.registerLazySingleton<CartViewModel>(() => CartViewModel());
  sl.registerFactory<HomeViewModel>(() => HomeViewModel(sl<ProductRepository>()));
  sl.registerFactory<ProductViewModel>(() => ProductViewModel(sl<ProductRepository>()));
}
