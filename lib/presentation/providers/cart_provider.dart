// lib/presentation/providers/cart_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/domain/model/producto.dart';

class CartItem {
  final Producto producto;
  final int     quantity;
  const CartItem({required this.producto, required this.quantity});

  CartItem copyWith({int? quantity}) =>
      CartItem(producto: producto, quantity: quantity ?? this.quantity);

  double get subtotal => producto.precio * quantity;
}

class CartState {
  final List<CartItem> items;
  const CartState({this.items = const []});

  int    get totalItems   => items.fold(0, (s, i) => s + i.quantity);
  double get subtotal     => items.fold(0.0, (s, i) => s + i.subtotal);
  double get totalWithTax => items.fold(0.0, (s, i) => s + (i.producto.precioConImpuesto ?? i.producto.precio) * i.quantity);

  CartState copyWith({List<CartItem>? items}) => CartState(items: items ?? this.items);
}

class CartNotifier extends StateNotifier<CartState> {
  CartNotifier() : super(const CartState());

  void addItem(Producto producto, {int quantity = 1}) {
    final idx = state.items.indexWhere((i) => i.producto.id == producto.id);
    if (idx >= 0) {
      final updated = List<CartItem>.from(state.items);
      final newQty  = (updated[idx].quantity + quantity).clamp(1, producto.stock);
      updated[idx]  = updated[idx].copyWith(quantity: newQty);
      state = state.copyWith(items: updated);
    } else {
      state = state.copyWith(items: [...state.items, CartItem(producto: producto, quantity: quantity)]);
    }
  }

  void updateQuantity(int productId, int quantity) {
    if (quantity <= 0) {
      removeItem(productId);
      return;
    }
    state = state.copyWith(
      items: state.items.map((i) =>
        i.producto.id == productId ? i.copyWith(quantity: quantity) : i,
      ).toList(),
    );
  }

  void removeItem(int productId) {
    state = state.copyWith(
      items: state.items.where((i) => i.producto.id != productId).toList(),
    );
  }

  void clearCart() => state = const CartState();
}

final cartProvider = StateNotifierProvider<CartNotifier, CartState>(
  (_) => CartNotifier(),
);


