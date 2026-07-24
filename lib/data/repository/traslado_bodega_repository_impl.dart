import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/data/remote/api/traslado_bodega_remote_datasource.dart';
import 'package:flutter_inventario_app/domain/repository/traslado_bodega_repository.dart';
import 'package:flutter_inventario_app/domain/model/traslado_bodega.dart';

class TrasladoBodegaRepositoryImpl implements TrasladoBodegaRepository {
  final TrasladoBodegaRemoteDataSource _datasource;

  TrasladoBodegaRepositoryImpl(this._datasource);

  @override
  Future<List<TrasladoBodega>> getTraslados() => _datasource.getTraslados();

  @override
  Future<TrasladoBodega> createTraslado(TrasladoBodega traslado) => _datasource.createTraslado(traslado);

  @override
  Future<void> completarTraslado(int id) => _datasource.completarTraslado(id);
}

final trasladoBodegaRepositoryProvider = Provider<TrasladoBodegaRepository>((ref) {
  final datasource = ref.watch(trasladoBodegaDatasourceProvider);
  return TrasladoBodegaRepositoryImpl(datasource);
});

