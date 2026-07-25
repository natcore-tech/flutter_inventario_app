import 'package:flutter_inventario_app/domain/model/producto.dart';

class CartItem {
  final int id;
  final Producto producto;
  final int cantidad;
  final DateTime agregadoEn;

  CartItem({
    required this.id,
    required this.producto,
    required this.cantidad,
    required this.agregadoEn,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'],
      producto: Producto.fromJson(json['producto_detalle']),
      cantidad: json['cantidad'],
      agregadoEn: DateTime.parse(json['agregado_en']),
    );
  }
}

class Cart {
  final int id;
  final int usuarioId;
  final List<CartItem> items;
  final double total;

  Cart({
    required this.id,
    required this.usuarioId,
    required this.items,
    required this.total,
  });

  factory Cart.fromJson(Map<String, dynamic> json) {
    var itemsList = json['items'] as List;
    return Cart(
      id: json['id'],
      usuarioId: json['usuario'],
      items: itemsList.map((i) => CartItem.fromJson(i)).toList(),
      total: double.tryParse(json['total']?.toString() ?? '') ?? 0.0,
    );
  }
}
