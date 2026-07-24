
import 'package:flutter_inventario_app/domain/model/producto_lite.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/domain/repository/producto_lite_repository.dart';
import 'package:flutter_inventario_app/data/repository/producto_lite_repository_impl.dart';

final productosSearchProvider =
    FutureProvider.family<List<ProductoLite>, String>((ref, query) {
  return ref.watch(productoLiteRepositoryProvider).getProductos(search: query);
});
