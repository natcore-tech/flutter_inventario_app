import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/data/remote/api/turno_caja_remote_datasource.dart';
import 'package:flutter_inventario_app/domain/repository/turno_caja_repository.dart';
import 'package:flutter_inventario_app/domain/model/turno_caja.dart';

class TurnoCajaRepositoryImpl implements TurnoCajaRepository {
  final TurnoCajaRemoteDatasource _datasource;

  TurnoCajaRepositoryImpl(this._datasource);

  @override
  Future<List<TurnoCaja>> getTurnos() => _datasource.getTurnos();

  @override
  Future<TurnoCaja?> getTurnoAbiertoActual() => _datasource.getTurnoAbiertoActual();

  @override
  Future<TurnoCaja> abrirTurno(double montoApertura) => _datasource.abrirTurno(montoApertura);

  @override
  Future<TurnoCaja> cerrarTurno({
    required int id,
    required double montoCierre,
    String observaciones = '',
  }) => _datasource.cerrarTurno(id: id, montoCierre: montoCierre, observaciones: observaciones);
}

final turnoCajaRepositoryProvider = Provider<TurnoCajaRepository>((ref) {
  final datasource = ref.watch(turnoCajaDatasourceProvider);
  return TurnoCajaRepositoryImpl(datasource);
});

