import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/data/remote/api/categoria_remote_datasource.dart';
import 'package:flutter_inventario_app/domain/repository/categoria_repository.dart';
import 'package:flutter_inventario_app/domain/model/categoria.dart';

class CategoriaRepositoryImpl implements CategoriaRepository {
  final CategoriaRemoteDataSource _datasource;

  CategoriaRepositoryImpl(this._datasource);

  @override
  Future<List<Categoria>> getCategorias() => _datasource.getCategorias();

  @override
  Future<Categoria> createCategoria(Categoria categoria) => _datasource.createCategoria(categoria);

  @override
  Future<Categoria> updateCategoria(Categoria categoria) => _datasource.updateCategoria(categoria);

  @override
  Future<void> deleteCategoria(int id) => _datasource.deleteCategoria(id);
}

final categoriaRepositoryProvider = Provider<CategoriaRepository>((ref) {
  final datasource = ref.watch(categoriaDatasourceProvider);
  return CategoriaRepositoryImpl(datasource);
});

