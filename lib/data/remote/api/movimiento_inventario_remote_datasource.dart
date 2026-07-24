import 'package:flutter_inventario_app/data/remote/api/dio_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// lib/data/remote/api/movimiento_inventario_remote_datasource.dart

import 'package:dio/dio.dart';
import 'package:flutter_inventario_app/domain/model/movimiento_inventario.dart';
import '../../../core/error/api_exception.dart';

class MovimientoInventarioRemoteDataSource {
  final Dio _dio;

  MovimientoInventarioRemoteDataSource(this._dio);

  Future<List<MovimientoInventario>> getMovimientos() async {
    try {
      final response = await _dio.get('/movimientos/');
      
      List<dynamic> data;
      if (response.data is Map<String, dynamic> && response.data.containsKey('results')) {
        data = response.data['results'];
      } else {
        data = response.data as List; // Fallback
      }

      return data.map((json) => MovimientoInventario.fromJson(json)).toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<MovimientoInventario> createMovimiento(MovimientoInventario movimiento) async {
    try {
      final response = await _dio.post(
        '/movimientos/',
        data: movimiento.toJson(),
      );
      return MovimientoInventario.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<MovimientoInventario> updateMovimiento(MovimientoInventario movimiento) async {
    try {
      final response = await _dio.put(
        '/movimientos/${movimiento.id}/',
        data: movimiento.toJson(),
      );
      return MovimientoInventario.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<void> deleteMovimiento(int id) async {
    try {
      await _dio.delete('/movimientos/$id/');
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}




final movimientoInventarioDatasourceProvider = Provider<MovimientoInventarioRemoteDataSource>((ref) {
  return MovimientoInventarioRemoteDataSource(ref.watch(dioProvider));
});
