import 'package:flutter_inventario_app/domain/model/orden_compra.dart';

abstract class OrdenCompraRepository {
  Future<List<OrdenCompra>> getOrdenesCompra();
  Future<OrdenCompra> getOrdenCompraById(int id);
  Future<OrdenCompra> createOrdenCompra(OrdenCompra orden);
  Future<OrdenCompra> updateOrdenCompra(OrdenCompra orden);
  Future<void> deleteOrdenCompra(int id);
}
