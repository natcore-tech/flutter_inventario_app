import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/data/remote/api/venta_remote_datasource.dart';
import 'package:flutter_inventario_app/domain/repository/venta_repository.dart';
import 'package:flutter_inventario_app/domain/model/venta.dart';

class VentaRepositoryImpl implements VentaRepository {
  final VentaRemoteDatasource _datasource;

  VentaRepositoryImpl(this._datasource);

  @override
  Future<List<Venta>> getVentas() => _datasource.getVentas();

  @override
  Future<Venta> crearVenta({
    required int clienteId,
    required List<VentaDetalle> detalles,
    List<PagoVenta> pagos = const [],
  }) => _datasource.crearVenta(clienteId: clienteId, detalles: detalles, pagos: pagos);

  @override
  Future<Venta> anularVenta(int id) => _datasource.anularVenta(id);
}

final ventaRepositoryProvider = Provider<VentaRepository>((ref) {
  final datasource = ref.watch(ventaDatasourceProvider);
  return VentaRepositoryImpl(datasource);
});

