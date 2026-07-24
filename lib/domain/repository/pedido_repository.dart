import 'package:flutter_inventario_app/domain/model/pedido.dart';

abstract class PedidoRepository {
  Future<PaginatedOrders> getOrders({int? page, String? status});
  Future<Pedido>                getOrder(int id);
  Future<Pedido>                createOrder();
  Future<Pedido>                addItem(int pedidoId, int productId, int quantity);
  Future<Pedido>                confirmOrder(int pedidoId);
  Future<Pedido>                updateStatus(int pedidoId, String status);
  Future<Map<String, dynamic>> getStats();
}
