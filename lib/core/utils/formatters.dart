// lib/core/utils/formatters.dart

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_inventario_app/domain/model/pedido.dart';

String formatPrice(double value, {String currency = '\$'}) =>
    '$currency${value.toStringAsFixed(2)}';

String formatPriceStr(String value, {String currency = '\$'}) {
  final num = double.tryParse(value) ?? 0.0;
  return formatPrice(num, currency: currency);
}

String formatDate(String iso) {
  try {
    final dt = DateTime.parse(iso).toLocal();
    return DateFormat('dd MMM yyyy', 'es').format(dt);
  } catch (_) {
    return iso.substring(0, 10);
  }
}

String formatDateTime(String iso) {
  try {
    final dt = DateTime.parse(iso).toLocal();
    return DateFormat('dd MMM yyyy Â· HH:mm', 'es').format(dt);
  } catch (_) {
    return iso.substring(0, 16);
  }
}

String truncate(String text, int max) =>
    text.length <= max ? text : '${text.substring(0, max).trimRight()}â€¦';

Color orderStatusColor(PedidoStatus status) {
  switch (status) {
    case PedidoStatus.pending:   return const Color(0xFFF59E0B);
    case PedidoStatus.confirmed: return const Color(0xFF3B82F6);
    case PedidoStatus.shipped:   return const Color(0xFF8B5CF6);
    case PedidoStatus.delivered: return const Color(0xFF22C55E);
    case PedidoStatus.cancelled: return const Color(0xFFEF4444);
  }
}

