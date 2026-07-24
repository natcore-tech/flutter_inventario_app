import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/data/remote/api/ajuste_inventario_remote_datasource.dart';
import 'package:flutter_inventario_app/domain/repository/ajuste_inventario_repository.dart';
import 'package:flutter_inventario_app/domain/model/ajuste_inventario.dart';

class AjusteInventarioRepositoryImpl implements AjusteInventarioRepository {
  final AjusteInventarioRemoteDataSource _datasource;

  AjusteInventarioRepositoryImpl(this._datasource);

  @override
  Future<List<AjusteInventario>> getAjustes() => _datasource.getAjustes();

  @override
  Future<AjusteInventario> createAjuste(AjusteInventario ajuste) => _datasource.createAjuste(ajuste);

  @override
  Future<AjusteInventario> updateAjuste(AjusteInventario ajuste) => _datasource.updateAjuste(ajuste);

  @override
  Future<void> deleteAjuste(int id) => _datasource.deleteAjuste(id);
}

final ajusteInventarioRepositoryProvider = Provider<AjusteInventarioRepository>((ref) {
  final datasource = ref.watch(ajusteInventarioDatasourceProvider);
  return AjusteInventarioRepositoryImpl(datasource);
});

