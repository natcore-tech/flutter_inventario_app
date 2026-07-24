import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/data/remote/api/proveedor_lite_remote_datasource.dart';
import 'package:flutter_inventario_app/domain/repository/proveedor_lite_repository.dart';
import 'package:flutter_inventario_app/domain/model/proveedor_lite.dart';

class ProveedorLiteRepositoryImpl implements ProveedorLiteRepository {
  final ProveedorLiteRemoteDatasource _datasource;

  ProveedorLiteRepositoryImpl(this._datasource);

  @override
  Future<List<ProveedorLite>> getProveedores() => _datasource.getProveedores();
}

final proveedorLiteRepositoryProvider = Provider<ProveedorLiteRepository>((ref) {
  final datasource = ref.watch(proveedorLiteDatasourceProvider);
  return ProveedorLiteRepositoryImpl(datasource);
});

