import 'package:flutter_inventario_app/domain/model/turno_caja.dart';

abstract class TurnoCajaRepository {
  Future<List<TurnoCaja>> getTurnos();
  Future<TurnoCaja?> getTurnoAbiertoActual();
  Future<TurnoCaja> abrirTurno(double montoApertura);
  Future<TurnoCaja> cerrarTurno({
    required int id,
    required double montoCierre,
    String observaciones = '',
  });
}
