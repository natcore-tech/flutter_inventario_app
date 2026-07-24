import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/data/remote/api/marca_remote_datasource.dart';
import 'package:flutter_inventario_app/domain/repository/marca_repository.dart';
import 'package:flutter_inventario_app/domain/model/marca.dart';

class MarcaRepositoryImpl implements MarcaRepository {
  final MarcaRemoteDataSource _datasource;

  MarcaRepositoryImpl(this._datasource);

  @override
  Future<List<Marca>> getMarcas() => _datasource.getMarcas();

  @override
  Future<Marca> createMarca(Marca marca) => _datasource.createMarca(marca);

  @override
  Future<Marca> updateMarca(Marca marca) => _datasource.updateMarca(marca);

  @override
  Future<void> deleteMarca(int id) => _datasource.deleteMarca(id);
}

final marcaRepositoryProvider = Provider<MarcaRepository>((ref) {
  final datasource = ref.watch(marcaDatasourceProvider);
  return MarcaRepositoryImpl(datasource);
});

