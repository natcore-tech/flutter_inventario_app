import 'package:flutter_inventario_app/domain/model/proveedor.dart';

abstract class ProveedorRepository {
  Future<List<Proveedor>> getProveedores();
  Future<Proveedor> getProveedorById(int id);
  Future<Proveedor> createProveedor(Proveedor proveedor);
  Future<Proveedor> updateProveedor(Proveedor proveedor);
  Future<void> deleteProveedor(int id);
}
