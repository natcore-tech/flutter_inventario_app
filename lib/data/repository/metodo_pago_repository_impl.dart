import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/data/remote/api/metodo_pago_remote_datasource.dart';
import 'package:flutter_inventario_app/domain/repository/metodo_pago_repository.dart';
import 'package:flutter_inventario_app/domain/model/metodo_pago.dart';

class MetodoPagoRepositoryImpl implements MetodoPagoRepository {
  final MetodoPagoRemoteDatasource _datasource;

  MetodoPagoRepositoryImpl(this._datasource);

  @override
  Future<List<MetodoPago>> getMetodosPago() => _datasource.getMetodosPago();

  @override
  Future<MetodoPago> createMetodoPago(Map<String, dynamic> payload) => _datasource.createMetodoPago(payload);

  @override
  Future<MetodoPago> updateMetodoPago(int id, Map<String, dynamic> payload) => _datasource.updateMetodoPago(id, payload);

  @override
  Future<void> deleteMetodoPago(int id) => _datasource.deleteMetodoPago(id);
}

final metodoPagoRepositoryProvider = Provider<MetodoPagoRepository>((ref) {
  final datasource = ref.watch(metodoPagoDatasourceProvider);
  return MetodoPagoRepositoryImpl(datasource);
});

