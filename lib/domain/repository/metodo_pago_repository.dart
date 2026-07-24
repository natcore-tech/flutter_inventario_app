import 'package:flutter_inventario_app/domain/model/metodo_pago.dart';

abstract class MetodoPagoRepository {
  Future<List<MetodoPago>> getMetodosPago();
  Future<MetodoPago> createMetodoPago(Map<String, dynamic> payload);
  Future<MetodoPago> updateMetodoPago(int id, Map<String, dynamic> payload);
  Future<void> deleteMetodoPago(int id);
}
