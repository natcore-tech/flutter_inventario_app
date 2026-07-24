import 'package:flutter_inventario_app/domain/model/ajuste_inventario.dart';

abstract class AjusteInventarioRepository {
  Future<List<AjusteInventario>> getAjustes();
  Future<AjusteInventario> createAjuste(AjusteInventario ajuste);
  Future<AjusteInventario> updateAjuste(AjusteInventario ajuste);
  Future<void> deleteAjuste(int id);
}
