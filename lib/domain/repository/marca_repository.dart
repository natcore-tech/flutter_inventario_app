import 'package:flutter_inventario_app/domain/model/marca.dart';

abstract class MarcaRepository {
  Future<List<Marca>> getMarcas();
  Future<Marca> createMarca(Marca marca);
  Future<Marca> updateMarca(Marca marca);
  Future<void> deleteMarca(int id);
}
