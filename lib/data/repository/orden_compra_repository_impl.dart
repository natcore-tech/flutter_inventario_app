import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/data/remote/api/orden_compra_remote_datasource.dart';
import 'package:flutter_inventario_app/domain/repository/orden_compra_repository.dart';
import 'package:flutter_inventario_app/domain/model/orden_compra.dart';

class OrdenCompraRepositoryImpl implements OrdenCompraRepository {
  final OrdenCompraRemoteDataSource _datasource;

  OrdenCompraRepositoryImpl(this._datasource);

  @override
  Future<List<OrdenCompra>> getOrdenesCompra() => _datasource.getOrdenesCompra();

  @override
  Future<OrdenCompra> getOrdenCompraById(int id) => _datasource.getOrdenCompraById(id);

  @override
  Future<OrdenCompra> createOrdenCompra(OrdenCompra orden) => _datasource.createOrdenCompra(orden);

  @override
  Future<OrdenCompra> updateOrdenCompra(OrdenCompra orden) => _datasource.updateOrdenCompra(orden);

  @override
  Future<void> deleteOrdenCompra(int id) => _datasource.deleteOrdenCompra(id);
}

final ordenCompraRepositoryProvider = Provider<OrdenCompraRepository>((ref) {
  final datasource = ref.watch(ordenCompraDatasourceProvider);
  return OrdenCompraRepositoryImpl(datasource);
});

