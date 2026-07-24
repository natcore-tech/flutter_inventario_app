import 'package:flutter_inventario_app/domain/model/producto_lite.dart';

abstract class ProductoLiteRepository {
  Future<List<ProductoLite>> getProductos({String? search});
}
