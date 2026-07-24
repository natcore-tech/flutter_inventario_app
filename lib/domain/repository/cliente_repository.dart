import 'package:flutter_inventario_app/domain/model/cliente.dart';

abstract class ClienteRepository {
  Future<List<Cliente>> getClientes();
  Future<Cliente> createCliente(Map<String, dynamic> payload);
  Future<Cliente> updateCliente(int id, Map<String, dynamic> payload);
  Future<void> deleteCliente(int id);
}
