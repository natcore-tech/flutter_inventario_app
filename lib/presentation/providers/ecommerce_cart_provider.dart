import 'package:flutter_inventario_app/data/remote/api/ecommerce_remote_datasource.dart';
import 'package:flutter_inventario_app/domain/model/cart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final ecommerceCartProvider = StateNotifierProvider<EcommerceCartNotifier, AsyncValue<Cart?>>((ref) {
  final api = ref.watch(ecommerceDatasourceProvider);
  return EcommerceCartNotifier(api);
});

class EcommerceCartNotifier extends StateNotifier<AsyncValue<Cart?>> {
  final EcommerceRemoteDataSource _api;

  EcommerceCartNotifier(this._api) : super(const AsyncValue.loading()) {
    loadCart();
  }

  Future<void> loadCart() async {
    try {
      state = const AsyncValue.loading();
      final cart = await _api.getCarrito();
      state = AsyncValue.data(cart);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> addItem(int productoId, int cantidad) async {
    try {
      final cart = await _api.agregarAlCarrito(productoId, cantidad);
      state = AsyncValue.data(cart);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> removeItem(int productoId) async {
    try {
      final cart = await _api.removerDelCarrito(productoId);
      state = AsyncValue.data(cart);
    } catch (e) {
      rethrow;
    }
  }
}
