import 'package:flutter_inventario_app/domain/model/venta.dart';

abstract class VentaRepository {
  Future<List<Venta>> getVentas();
  Future<Venta> crearVenta({
    required int clienteId,
    required List<VentaDetalle> detalles,
    List<PagoVenta> pagos = const [],
  });
  Future<Venta> anularVenta(int id);
}
