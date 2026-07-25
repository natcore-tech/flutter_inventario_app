// lib/data/remote/api/pedido_remote_datasource.dart

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/error/api_exception.dart';
import 'dio_client.dart';
import 'package:flutter_inventario_app/domain/model/pedido.dart';

abstract class OrderRemoteDatasource {
  Future<PaginatedOrders>      getOrders({int? page, String? status});
  Future<Pedido>                getOrder(int id);
  Future<Pedido>                createOrder();
  Future<Pedido>                addItem(int pedidoId, int productId, int quantity);
  Future<Pedido>                confirmOrder(int pedidoId);
  Future<Pedido>                updateStatus(int pedidoId, String status);
  Future<Map<String, dynamic>> getStats();
}

class OrderRemoteDatasourceImpl implements OrderRemoteDatasource {
  final Dio _dio;
  OrderRemoteDatasourceImpl(this._dio);

  @override
  Future<PaginatedOrders> getOrders({int? page, String? status}) async {
    try {
      final params = <String, dynamic>{
        if (page   != null) 'page':   page,
        if (status != null) 'status': status,
      };
      final res = await _dio.get('/pedidos/', queryParameters: params);
      return PaginatedOrders.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        return const PaginatedOrders(count: 0, next: null, results: []);
      }
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<Pedido> getOrder(int id) async {
    try {
      final res = await _dio.get('/pedidos/$id/');
      return Pedido.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<Pedido> createOrder() async {
    try {
      final res = await _dio.post('/pedidos/', data: {});
      return Pedido.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<Pedido> addItem(int pedidoId, int productId, int quantity) async {
    try {
      final res = await _dio.post(
        '/pedidos/$pedidoId/add-item/',
        data: {'product_id': productId, 'quantity': quantity},
      );
      return Pedido.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<Pedido> confirmOrder(int pedidoId) async {
    try {
      final res = await _dio.post('/pedidos/$pedidoId/confirm/');
      return Pedido.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<Pedido> updateStatus(int pedidoId, String status) async {
    try {
      final res = await _dio.post(
        '/pedidos/$pedidoId/update-status/',
        data: {'status': status},
      );
      return Pedido.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<Map<String, dynamic>> getStats() async {
    try {
      final res = await _dio.get('/pedidos/stats/');
      return res.data as Map<String, dynamic>;
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}

final pedidoDatasourceProvider = Provider<OrderRemoteDatasource>((ref) {
  return OrderRemoteDatasourceImpl(ref.watch(dioProvider));
});
