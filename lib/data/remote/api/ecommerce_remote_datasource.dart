import 'package:dio/dio.dart';
import 'package:flutter_inventario_app/core/error/api_exception.dart';
import 'package:flutter_inventario_app/data/remote/api/dio_client.dart';
import 'package:flutter_inventario_app/domain/model/cart.dart';
import 'package:flutter_inventario_app/domain/model/ecommerce_order.dart';
import 'package:flutter_inventario_app/domain/model/producto.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EcommerceRemoteDataSource {
  final Dio _dio;

  EcommerceRemoteDataSource(this._dio);

  // -- Catálogo Público --
  Future<List<Producto>> getProductosPublicos() async {
    try {
      final response = await _dio.get('/ecommerce/productos/');
      List<dynamic> data;
      if (response.data is Map<String, dynamic> && response.data.containsKey('results')) {
        data = response.data['results'];
      } else {
        data = response.data as List;
      }
      return data.map((json) => Producto.fromJson(json)).toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  // -- Carrito --
  Future<Cart> getCarrito() async {
    try {
      final response = await _dio.get('/ecommerce/carrito/');
      return Cart.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<Cart> agregarAlCarrito(int productoId, int cantidad) async {
    try {
      final response = await _dio.post(
        '/ecommerce/carrito/agregar_item/',
        data: {'producto_id': productoId, 'cantidad': cantidad},
      );
      return Cart.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<Cart> removerDelCarrito(int productoId) async {
    try {
      final response = await _dio.delete(
        '/ecommerce/carrito/remover_item/',
        data: {'producto_id': productoId},
      );
      return Cart.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  // -- Checkout y Pagos --
  Future<Map<String, dynamic>> checkout(String telefonoPayphone) async {
    try {
      final response = await _dio.post(
        '/ecommerce/checkout/',
        data: {'telefono_payphone': telefonoPayphone},
      );
      return response.data;
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  // -- Pedidos --
  Future<List<EcommerceOrder>> getMisPedidos() async {
    try {
      final response = await _dio.get('/ecommerce/pedidos/');
      List<dynamic> data;
      if (response.data is Map<String, dynamic> && response.data.containsKey('results')) {
        data = response.data['results'];
      } else {
        data = response.data as List;
      }
      return data.map((json) => EcommerceOrder.fromJson(json)).toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}

final ecommerceDatasourceProvider = Provider<EcommerceRemoteDataSource>((ref) {
  return EcommerceRemoteDataSource(ref.watch(dioProvider));
});
