import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/data/remote/api/producto_remote_datasource.dart';
import 'package:flutter_inventario_app/domain/repository/producto_repository.dart';
import 'package:flutter_inventario_app/domain/model/producto.dart';

class ProductoRepositoryImpl implements ProductoRepository {
  final ProductoRemoteDataSource _datasource;

  ProductoRepositoryImpl(this._datasource);

  @override
  Future<List<Producto>> getProductos() => _datasource.getProductos();

  @override
  Future<Producto> createProducto(Producto producto) => _datasource.createProducto(producto);

  @override
  Future<Producto> updateProducto(Producto producto) => _datasource.updateProducto(producto);

  @override
  Future<void> deleteProducto(int id) => _datasource.deleteProducto(id);

  @override
  Future<void> reabastecerProducto(int id, int cantidad) => _datasource.reabastecerProducto(id, cantidad);

  @override
  Future<List<Producto>> getProductosDisponibles() => _datasource.getProductosDisponibles();
}

final productoRepositoryProvider = Provider<ProductoRepository>((ref) {
  final datasource = ref.watch(productoDatasourceProvider);
  return ProductoRepositoryImpl(datasource);
});

