// lib/presentation/providers/admin/productos_admin_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/domain/repository/producto_lite_repository.dart';
import 'package:flutter_inventario_app/data/repository/producto_lite_repository_impl.dart';
import 'package:flutter_inventario_app/domain/model/producto_lite.dart';

class ProductosAdminState {
  final List<ProductoLite> productos;
  final bool isLoading;
  final String? error;

  const ProductosAdminState({
    this.productos = const [],
    this.isLoading = false,
    this.error,
  });

  ProductosAdminState copyWith({
    List<ProductoLite>? productos,
    bool? isLoading,
    String? error,
  }) => ProductosAdminState(
    productos: productos ?? this.productos,
    isLoading: isLoading ?? this.isLoading,
    error: error,
  );
}

class ProductosAdminNotifier extends StateNotifier<ProductosAdminState> {
  final ProductoLiteRepository _datasource;

  ProductosAdminNotifier(this._datasource) : super(const ProductosAdminState()) {
    load();
  }

  Future<void> load() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final result = await _datasource.getProductos();
      state = state.copyWith(productos: result, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

}

final productosAdminProvider =
    StateNotifierProvider<ProductosAdminNotifier, ProductosAdminState>((ref) {
  return ProductosAdminNotifier(ref.watch(productoLiteRepositoryProvider));
});
