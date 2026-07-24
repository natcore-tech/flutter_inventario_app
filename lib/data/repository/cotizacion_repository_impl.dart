import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/data/remote/api/cotizacion_remote_datasource.dart';
import 'package:flutter_inventario_app/domain/repository/cotizacion_repository.dart';
import 'package:flutter_inventario_app/domain/model/cotizacion.dart';

class CotizacionRepositoryImpl implements CotizacionRepository {
  final CotizacionRemoteDatasource _datasource;

  CotizacionRepositoryImpl(this._datasource);

  @override
  Future<List<Cotizacion>> getCotizaciones() => _datasource.getCotizaciones();

  @override
  Future<Cotizacion> crearCotizacion({
    required int proveedorId,
    required String codigoCotizacion,
    required DateTime fechaValidez,
    required double totalPropuesto,
    required List<CotizacionDetalle> detalles,
  }) => _datasource.crearCotizacion(proveedorId: proveedorId, codigoCotizacion: codigoCotizacion, fechaValidez: fechaValidez, totalPropuesto: totalPropuesto, detalles: detalles);

  @override
  Future<void> deleteCotizacion(int id) => _datasource.deleteCotizacion(id);
}

final cotizacionRepositoryProvider = Provider<CotizacionRepository>((ref) {
  final datasource = ref.watch(cotizacionDatasourceProvider);
  return CotizacionRepositoryImpl(datasource);
});

