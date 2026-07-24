import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/data/remote/api/unidad_medida_remote_datasource.dart';
import 'package:flutter_inventario_app/domain/repository/unidad_medida_repository.dart';
import 'package:flutter_inventario_app/domain/model/unidad_medida.dart';

class UnidadMedidaRepositoryImpl implements UnidadMedidaRepository {
  final UnidadMedidaRemoteDataSource _datasource;

  UnidadMedidaRepositoryImpl(this._datasource);

  @override
  Future<List<UnidadMedida>> getUnidades() => _datasource.getUnidades();

  @override
  Future<UnidadMedida> createUnidad(UnidadMedida unidad) => _datasource.createUnidad(unidad);

  @override
  Future<UnidadMedida> updateUnidad(UnidadMedida unidad) => _datasource.updateUnidad(unidad);

  @override
  Future<void> deleteUnidad(int id) => _datasource.deleteUnidad(id);
}

final unidadMedidaRepositoryProvider = Provider<UnidadMedidaRepository>((ref) {
  final datasource = ref.watch(unidadMedidaDatasourceProvider);
  return UnidadMedidaRepositoryImpl(datasource);
});

