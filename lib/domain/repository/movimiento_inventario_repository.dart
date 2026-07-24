import 'package:flutter_inventario_app/domain/model/movimiento_inventario.dart';

abstract class MovimientoInventarioRepository {
  Future<List<MovimientoInventario>> getMovimientos();
  Future<MovimientoInventario> createMovimiento(MovimientoInventario movimiento);
  Future<MovimientoInventario> updateMovimiento(MovimientoInventario movimiento);
  Future<void> deleteMovimiento(int id);
}
