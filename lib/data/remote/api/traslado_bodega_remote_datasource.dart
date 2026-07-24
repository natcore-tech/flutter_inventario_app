import 'package:flutter_inventario_app/data/remote/api/dio_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// lib/data/remote/api/traslado_bodega_remote_datasource.dart

import 'package:dio/dio.dart';
import 'package:flutter_inventario_app/domain/model/traslado_bodega.dart';
import '../../../core/error/api_exception.dart';

class TrasladoBodegaRemoteDataSource {
  final Dio _dio;

  TrasladoBodegaRemoteDataSource(this._dio);

  Future<List<TrasladoBodega>> getTraslados() async {
    try {
      final response = await _dio.get('/traslados-bodegas/');
      final data = (response.data is Map<String, dynamic> && (response.data as Map<String, dynamic>).containsKey('results'))
          ? (response.data as Map<String, dynamic>)['results'] as List<dynamic>
          : response.data as List<dynamic>;
      return data.map((json) => TrasladoBodega.fromJson(json)).toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<TrasladoBodega> createTraslado(TrasladoBodega traslado) async {
    try {
      final response = await _dio.post(
        '/traslados-bodegas/',
        data: traslado.toJson(),
      );
      return TrasladoBodega.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<void> completarTraslado(int id) async {
    try {
      await _dio.post('/traslados-bodegas/$id/completar/');
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}




final trasladoBodegaDatasourceProvider = Provider<TrasladoBodegaRemoteDataSource>((ref) {
  return TrasladoBodegaRemoteDataSource(ref.watch(dioProvider));
});
