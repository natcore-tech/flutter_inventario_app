import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/data/remote/api/cliente_remote_datasource.dart';
import 'package:flutter_inventario_app/domain/repository/cliente_repository.dart';
import 'package:flutter_inventario_app/domain/model/cliente.dart';

class ClienteRepositoryImpl implements ClienteRepository {
  final ClienteRemoteDatasource _datasource;

  ClienteRepositoryImpl(this._datasource);

  @override
  Future<List<Cliente>> getClientes() => _datasource.getClientes();

  @override
  Future<Cliente> createCliente(Map<String, dynamic> payload) => _datasource.createCliente(payload);

  @override
  Future<Cliente> updateCliente(int id, Map<String, dynamic> payload) => _datasource.updateCliente(id, payload);

  @override
  Future<void> deleteCliente(int id) => _datasource.deleteCliente(id);
}

final clienteRepositoryProvider = Provider<ClienteRepository>((ref) {
  final datasource = ref.watch(clienteDatasourceProvider);
  return ClienteRepositoryImpl(datasource);
});

