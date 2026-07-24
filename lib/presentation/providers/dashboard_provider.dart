// lib/presentation/providers/dashboard_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/domain/repository/categoria_repository.dart';
import 'package:flutter_inventario_app/data/repository/categoria_repository_impl.dart';
import 'package:flutter_inventario_app/domain/repository/producto_repository.dart';
import 'package:flutter_inventario_app/data/repository/producto_repository_impl.dart';
import 'package:flutter_inventario_app/domain/repository/pedido_repository.dart';
import 'package:flutter_inventario_app/data/repository/pedido_repository_impl.dart';
import 'package:flutter_inventario_app/data/repository/pedido_repository_impl.dart';
import 'package:flutter_inventario_app/domain/repository/user_repository.dart';
import 'package:flutter_inventario_app/data/repository/user_repository_impl.dart';
import '../../data/remote/api/dio_client.dart';
import 'package:flutter_inventario_app/domain/model/producto.dart';

sealed class DashboardState {
  const DashboardState();
}
class DashboardLoading extends DashboardState {
  const DashboardLoading();
}
class DashboardError extends DashboardState {
  final String message;
  const DashboardError(this.message);
}
class DashboardSuccess extends DashboardState {
  final DashboardData data;
  final DateTime loadedAt;
  const DashboardSuccess({required this.data, required this.loadedAt});
}

class DashboardData {
  final int totalActiveProducts;
  final int outOfStockProducts;
  final int activeCategories;
  final int totalCategories;
  final int totalUsers;
  final int activeUsers;
  final int pendingOrders;
  final int totalOrders;
  final double totalRevenue;
  final double avgPrice;
  final Map<String, int> ordersByStatus;
  final List<Producto> lowStockProductos;

  const DashboardData({
    required this.totalActiveProducts,
    required this.outOfStockProducts,
    required this.activeCategories,
    required this.totalCategories,
    required this.totalUsers,
    required this.activeUsers,
    required this.pendingOrders,
    required this.totalOrders,
    required this.totalRevenue,
    required this.avgPrice,
    required this.ordersByStatus,
    required this.lowStockProductos,
  });
}

class DashboardNotifier extends StateNotifier<DashboardState> {
  final CategoriaRepository _catDs;
  final ProductoRepository _prodDs;
  final PedidoRepository _pedidoDs;
  final UserRepository _userDs;

  DashboardNotifier(this._catDs, this._prodDs, this._pedidoDs, this._userDs)
      : super(const DashboardLoading()) {
    load();
  }

  Future<void> load() async {
    state = const DashboardLoading();
    try {
      final categorias = await _catDs.getCategorias();
      final productos = await _prodDs.getProductos();
      final pedidos = await _pedidoDs.getOrders();
      final usuarios = await _userDs.getUsers();

      final lowStock = productos.where((p) => p.stock < 10).toList();
      lowStock.sort((a, b) => a.stock.compareTo(b.stock));

      state = DashboardSuccess(
        loadedAt: DateTime.now(),
        data: DashboardData(
          totalActiveProducts: productos.where((p) => p.esActivo).length,
          outOfStockProducts: productos.where((p) => p.stock == 0).length,
          activeCategories: categorias.length,
          totalCategories: categorias.length,
          totalUsers: usuarios.count,
          activeUsers: usuarios.count,
          pendingOrders: 0,
          totalOrders: pedidos.results.length,
          totalRevenue: 0.0,
          avgPrice: 0.0,
          ordersByStatus: {},
          lowStockProductos: lowStock.take(10).toList(),
        ),
      );
    } catch (e) {
      state = DashboardError(e.toString());
    }
  }
}

final dashboardProvider = StateNotifierProvider<DashboardNotifier, DashboardState>((ref) {
  return DashboardNotifier(
    ref.watch(categoriaRepositoryProvider),
    ref.watch(productoRepositoryProvider),
    ref.watch(pedidoRepositoryProvider),
    ref.watch(userRepositoryProvider),
  );
});

