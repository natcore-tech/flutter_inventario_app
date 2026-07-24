import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/data/remote/api/movimiento_inventario_remote_datasource.dart';
import 'package:flutter_inventario_app/domain/repository/movimiento_inventario_repository.dart';
import 'package:flutter_inventario_app/domain/model/movimiento_inventario.dart';

class MovimientoInventarioRepositoryImpl implements MovimientoInventarioRepository {
  final MovimientoInventarioRemoteDataSource _datasource;

  MovimientoInventarioRepositoryImpl(this._datasource);

  @override
  Future<List<MovimientoInventario>> getMovimientos() => _datasource.getMovimientos();

  @override
  Future<MovimientoInventario> createMovimiento(MovimientoInventario movimiento) => _datasource.createMovimiento(movimiento);

  @override
  Future<MovimientoInventario> updateMovimiento(MovimientoInventario movimiento) => _datasource.updateMovimiento(movimiento);

  @override
  Future<void> deleteMovimiento(int id) => _datasource.deleteMovimiento(id);
}

final movimientoInventarioRepositoryProvider = Provider<MovimientoInventarioRepository>((ref) {
  final datasource = ref.watch(movimientoInventarioDatasourceProvider);
  return MovimientoInventarioRepositoryImpl(datasource);
});

