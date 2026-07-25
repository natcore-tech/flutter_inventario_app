import 'package:flutter_inventario_app/domain/model/producto.dart';

class EcommerceOrderDetail {
  final int id;
  final Producto producto;
  final int cantidad;
  final double precioUnitario;
  final double subtotal;

  EcommerceOrderDetail({
    required this.id,
    required this.producto,
    required this.cantidad,
    required this.precioUnitario,
    required this.subtotal,
  });

  factory EcommerceOrderDetail.fromJson(Map<String, dynamic> json) {
    return EcommerceOrderDetail(
      id: json['id'],
      producto: Producto.fromJson(json['producto_detalle']),
      cantidad: json['cantidad'],
      precioUnitario: double.tryParse(json['precio_unitario']?.toString() ?? '') ?? 0.0,
      subtotal: double.tryParse(json['subtotal']?.toString() ?? '') ?? 0.0,
    );
  }
}

class EcommerceOrder {
  final int id;
  final String fechaCreacion;
  final double total;
  final String estado;
  final String? telefonoPayphone;
  final String clientTransactionId;
  final String? transactionId;
  final List<EcommerceOrderDetail> detalles;

  EcommerceOrder({
    required this.id,
    required this.fechaCreacion,
    required this.total,
    required this.estado,
    this.telefonoPayphone,
    required this.clientTransactionId,
    this.transactionId,
    required this.detalles,
  });

  factory EcommerceOrder.fromJson(Map<String, dynamic> json) {
    var detallesList = json['detalles'] as List? ?? [];
    return EcommerceOrder(
      id: json['id'],
      fechaCreacion: json['fecha_creacion'] ?? '',
      total: double.tryParse(json['total']?.toString() ?? '') ?? 0.0,
      estado: json['estado'] ?? '',
      telefonoPayphone: json['telefono_payphone'],
      clientTransactionId: json['client_transaction_id'] ?? '',
      transactionId: json['transaction_id'],
      detalles: detallesList.map((i) => EcommerceOrderDetail.fromJson(i)).toList(),
    );
  }
}
