import 'dart:io';
import 'package:flutter_inventario_app/domain/model/producto.dart';

abstract class ProductoRepository {
  Future<List<Producto>> getProductos();
  Future<Producto> createProducto(Producto producto, {File? imageFile});
  Future<Producto> updateProducto(Producto producto, {File? imageFile});
  Future<void> deleteProducto(int id);
  Future<void> reabastecerProducto(int id, int cantidad);
  Future<List<Producto>> getProductosDisponibles();
}
