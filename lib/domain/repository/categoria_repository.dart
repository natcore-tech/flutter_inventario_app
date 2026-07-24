import 'package:flutter_inventario_app/domain/model/categoria.dart';

abstract class CategoriaRepository {
  Future<List<Categoria>> getCategorias();
  Future<Categoria> createCategoria(Categoria categoria);
  Future<Categoria> updateCategoria(Categoria categoria);
  Future<void> deleteCategoria(int id);
}
