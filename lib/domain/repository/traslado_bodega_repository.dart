import 'package:flutter_inventario_app/domain/model/traslado_bodega.dart';

abstract class TrasladoBodegaRepository {
  Future<List<TrasladoBodega>> getTraslados();
  Future<TrasladoBodega> createTraslado(TrasladoBodega traslado);
  Future<void> completarTraslado(int id);
}
