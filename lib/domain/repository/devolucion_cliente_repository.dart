import 'package:flutter_inventario_app/domain/model/devolucion_cliente.dart';

abstract class DevolucionClienteRepository {
  Future<List<DevolucionCliente>> getDevoluciones();
  Future<DevolucionCliente> createDevolucion(Map<String, dynamic> payload);
  Future<void> deleteDevolucion(int id);
}
