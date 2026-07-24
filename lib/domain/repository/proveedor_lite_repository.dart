import 'package:flutter_inventario_app/domain/model/proveedor_lite.dart';

abstract class ProveedorLiteRepository {
  Future<List<ProveedorLite>> getProveedores();
}
