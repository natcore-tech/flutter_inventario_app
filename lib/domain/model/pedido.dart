// lib/domain/model/pedido.dart


enum PedidoStatus {
  pending  ('pending',   'Pendiente'),
  confirmed('confirmed', 'Confirmado'),
  shipped  ('shipped',   'Enviado'),
  delivered('delivered', 'Entregado'),
  cancelled('cancelled', 'Cancelado');

  const PedidoStatus(this.value, this.label);
  final String value;
  final String label;

  static PedidoStatus fromValue(String v) =>
      PedidoStatus.values.firstWhere((s) => s.value == v, orElse: () => PedidoStatus.pending);
}

class PedidoItem {
  final int    id;
  final int    productId;
  final String productoNombre;
  final int    quantity;
  final double unitPrice;
  final double subtotal;

  const PedidoItem({
    required this.id,
    required this.productId,
    required this.productoNombre,
    required this.quantity,
    required this.unitPrice,
    required this.subtotal,
  });

  factory PedidoItem.fromJson(Map<String, dynamic> j) => PedidoItem(
    id:          j['id']                                       as int,
    productId:   (j['product'] as Map<String, dynamic>)['id'] as int,
    productoNombre: (j['product'] as Map<String, dynamic>)['name'] as String,
    quantity:    j['quantity']                                 as int,
    unitPrice:   double.parse(j['unit_price'].toString()),
    subtotal:    (j['subtotal'] as num).toDouble(),
  );
}

class Pedido {
  final int         id;
  final String      username;
  final PedidoStatus status;
  final double      total;
  final int         numItems;
  final List<PedidoItem> items;
  final String      createdAt;
  final String      updatedAt;

  const Pedido({
    required this.id,
    required this.username,
    required this.status,
    required this.total,
    required this.numItems,
    required this.items,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Pedido.fromJson(Map<String, dynamic> j) => Pedido(
    id:        j['id']                                 as int,
    username:  j['username']                           as String,
    status:    PedidoStatus.fromValue(j['status']       as String),
    total:     double.parse(j['total'].toString()),
    numItems:  j['num_items']                          as int,
    items:     (j['items'] as List)
               .map((e) => PedidoItem.fromJson(e as Map<String, dynamic>))
               .toList(),
    createdAt: j['created_at']                         as String,
    updatedAt: j['updated_at']                         as String,
  );

  Pedido copyWith({PedidoStatus? status}) => Pedido(
    id:        id,
    username:  username,
    status:    status ?? this.status,
    total:     total,
    numItems:  numItems,
    items:     items,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}

class PaginatedOrders {
  final int         count;
  final String?     next;
  final List<Pedido> results;

  const PaginatedOrders({
    required this.count,
    required this.next,
    required this.results,
  });

  factory PaginatedOrders.fromJson(Map<String, dynamic> j) => PaginatedOrders(
    count:   j['count']   as int,
    next:    j['next']    as String?,
    results: (j['results'] as List)
        .map((e) => Pedido.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}
