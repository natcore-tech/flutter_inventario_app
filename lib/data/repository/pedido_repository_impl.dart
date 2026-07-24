import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/data/remote/api/pedido_remote_datasource.dart';
import 'package:flutter_inventario_app/domain/repository/pedido_repository.dart';
import 'package:flutter_inventario_app/domain/model/pedido.dart';

class PedidoRepositoryImpl implements PedidoRepository {
  final OrderRemoteDatasource _datasource;

  PedidoRepositoryImpl(this._datasource);

  @override
  Future<PaginatedOrders> getOrders({int? page, String? status}) => _datasource.getOrders(page: page, status: status);
  
  @override
  Future<Pedido> getOrder(int id) => _datasource.getOrder(id);
  
  @override
  Future<Pedido> createOrder() => _datasource.createOrder();
  
  @override
  Future<Pedido> addItem(int pedidoId, int productId, int quantity) => _datasource.addItem(pedidoId, productId, quantity);
  
  @override
  Future<Pedido> confirmOrder(int pedidoId) => _datasource.confirmOrder(pedidoId);
  
  @override
  Future<Pedido> updateStatus(int pedidoId, String status) => _datasource.updateStatus(pedidoId, status);
  
  @override
  Future<Map<String, dynamic>> getStats() => _datasource.getStats();
}

final pedidoRepositoryProvider = Provider<PedidoRepository>((ref) {
  final datasource = ref.watch(pedidoDatasourceProvider);
  return PedidoRepositoryImpl(datasource);
});

