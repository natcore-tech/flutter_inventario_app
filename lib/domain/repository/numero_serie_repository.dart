import 'package:flutter_inventario_app/domain/model/numero_serie.dart';

abstract class NumeroSerieRepository {
  Future<List<NumeroSerie>> getNumerosSerie({int? productoId});
  Future<NumeroSerie> getNumeroSerieById(int id);
  Future<NumeroSerie> createNumeroSerie(NumeroSerie numeroSerie);
  Future<NumeroSerie> updateNumeroSerie(NumeroSerie numeroSerie);
  Future<void> deleteNumeroSerie(int id);
}
