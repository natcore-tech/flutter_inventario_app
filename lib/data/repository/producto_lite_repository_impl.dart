import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/data/remote/api/producto_lite_remote_datasource.dart';
import 'package:flutter_inventario_app/domain/repository/producto_lite_repository.dart';
import 'package:flutter_inventario_app/domain/model/producto_lite.dart';

class ProductoLiteRepositoryImpl implements ProductoLiteRepository {
  final ProductoLiteRemoteDatasource _datasource;

  ProductoLiteRepositoryImpl(this._datasource);

  @override
  Future<List<ProductoLite>> getProductos({String? search}) => _datasource.getProductos(search: search);
}

final productoLiteRepositoryProvider = Provider<ProductoLiteRepository>((ref) {
  final datasource = ref.watch(productoLiteDatasourceProvider);
  return ProductoLiteRepositoryImpl(datasource);
});

