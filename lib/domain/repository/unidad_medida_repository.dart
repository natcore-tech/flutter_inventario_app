import 'package:flutter_inventario_app/domain/model/unidad_medida.dart';

abstract class UnidadMedidaRepository {
  Future<List<UnidadMedida>> getUnidades();
  Future<UnidadMedida> createUnidad(UnidadMedida unidad);
  Future<UnidadMedida> updateUnidad(UnidadMedida unidad);
  Future<void> deleteUnidad(int id);
}
