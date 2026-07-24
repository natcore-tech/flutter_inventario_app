import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/data/remote/api/proveedor_remote_datasource.dart';
import 'package:flutter_inventario_app/domain/repository/proveedor_repository.dart';
import 'package:flutter_inventario_app/domain/model/proveedor.dart';

class ProveedorRepositoryImpl implements ProveedorRepository {
  final ProveedorRemoteDataSource _datasource;

  ProveedorRepositoryImpl(this._datasource);

  @override
  Future<List<Proveedor>> getProveedores() => _datasource.getProveedores();

  @override
  Future<Proveedor> getProveedorById(int id) => _datasource.getProveedorById(id);

  @override
  Future<Proveedor> createProveedor(Proveedor proveedor) => _datasource.createProveedor(proveedor);

  @override
  Future<Proveedor> updateProveedor(Proveedor proveedor) => _datasource.updateProveedor(proveedor);

  @override
  Future<void> deleteProveedor(int id) => _datasource.deleteProveedor(id);
}

final proveedorRepositoryProvider = Provider<ProveedorRepository>((ref) {
  final datasource = ref.watch(proveedorDatasourceProvider);
  return ProveedorRepositoryImpl(datasource);
});

