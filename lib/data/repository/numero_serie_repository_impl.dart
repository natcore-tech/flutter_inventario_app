import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/data/remote/api/numero_serie_remote_datasource.dart';
import 'package:flutter_inventario_app/domain/repository/numero_serie_repository.dart';
import 'package:flutter_inventario_app/domain/model/numero_serie.dart';

class NumeroSerieRepositoryImpl implements NumeroSerieRepository {
  final NumeroSerieRemoteDataSource _datasource;

  NumeroSerieRepositoryImpl(this._datasource);

  @override
  Future<List<NumeroSerie>> getNumerosSerie({int? productoId}) => _datasource.getNumerosSerie(productoId: productoId);

  @override
  Future<NumeroSerie> getNumeroSerieById(int id) => _datasource.getNumeroSerieById(id);

  @override
  Future<NumeroSerie> createNumeroSerie(NumeroSerie numeroSerie) => _datasource.createNumeroSerie(numeroSerie);

  @override
  Future<NumeroSerie> updateNumeroSerie(NumeroSerie numeroSerie) => _datasource.updateNumeroSerie(numeroSerie);

  @override
  Future<void> deleteNumeroSerie(int id) => _datasource.deleteNumeroSerie(id);
}

final numeroSerieRepositoryProvider = Provider<NumeroSerieRepository>((ref) {
  final datasource = ref.watch(numeroSerieDatasourceProvider);
  return NumeroSerieRepositoryImpl(datasource);
});

