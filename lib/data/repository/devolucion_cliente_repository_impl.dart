import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/data/remote/api/devolucion_cliente_remote_datasource.dart';
import 'package:flutter_inventario_app/domain/repository/devolucion_cliente_repository.dart';
import 'package:flutter_inventario_app/domain/model/devolucion_cliente.dart';

class DevolucionClienteRepositoryImpl implements DevolucionClienteRepository {
  final DevolucionClienteRemoteDatasource _datasource;

  DevolucionClienteRepositoryImpl(this._datasource);

  @override
  Future<List<DevolucionCliente>> getDevoluciones() => _datasource.getDevoluciones();

  @override
  Future<DevolucionCliente> createDevolucion(Map<String, dynamic> payload) => _datasource.createDevolucion(payload);

  @override
  Future<void> deleteDevolucion(int id) => _datasource.deleteDevolucion(id);
}

final devolucionClienteRepositoryProvider = Provider<DevolucionClienteRepository>((ref) {
  final datasource = ref.watch(devolucionClienteDatasourceProvider);
  return DevolucionClienteRepositoryImpl(datasource);
});

