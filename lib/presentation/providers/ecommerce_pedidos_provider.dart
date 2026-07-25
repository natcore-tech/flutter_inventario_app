import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/domain/model/ecommerce_order.dart';
import 'package:flutter_inventario_app/data/remote/api/ecommerce_remote_datasource.dart';

class EcommercePedidosState {
  final List<EcommerceOrder> orders;
  final bool isLoading;
  final String? error;

  const EcommercePedidosState({
    this.orders = const [],
    this.isLoading = false,
    this.error,
  });

  EcommercePedidosState copyWith({
    List<EcommerceOrder>? orders,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return EcommercePedidosState(
      orders: orders ?? this.orders,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class EcommercePedidosNotifier extends StateNotifier<EcommercePedidosState> {
  final EcommerceRemoteDataSource _datasource;

  EcommercePedidosNotifier(this._datasource) : super(const EcommercePedidosState()) {
    load();
  }

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final list = await _datasource.getMisPedidos();
      state = state.copyWith(isLoading: false, orders: list);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void refresh() => load();
}

final ecommercePedidosProvider = StateNotifierProvider<EcommercePedidosNotifier, EcommercePedidosState>((ref) {
  return EcommercePedidosNotifier(ref.watch(ecommerceDatasourceProvider));
});

final ecommercePedidoDetailProvider = FutureProvider.family<EcommerceOrder, int>((ref, id) async {
  final datasource = ref.watch(ecommerceDatasourceProvider);
  final list = await datasource.getMisPedidos();
  return list.firstWhere((p) => p.id == id);
});
