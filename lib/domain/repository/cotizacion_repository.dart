import 'package:flutter_inventario_app/domain/model/cotizacion.dart';

abstract class CotizacionRepository {
  Future<List<Cotizacion>> getCotizaciones();
  Future<Cotizacion> crearCotizacion({
    required int proveedorId,
    required String codigoCotizacion,
    required DateTime fechaValidez,
    required double totalPropuesto,
    required List<CotizacionDetalle> detalles,
  });
  Future<void> deleteCotizacion(int id);
}
