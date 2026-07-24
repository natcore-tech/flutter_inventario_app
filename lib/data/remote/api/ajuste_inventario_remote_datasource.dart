import 'package:flutter_inventario_app/data/remote/api/dio_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// lib/data/remote/api/ajuste_inventario_remote_datasource.dart

import 'package:dio/dio.dart';
import 'package:flutter_inventario_app/domain/model/ajuste_inventario.dart';
import '../../../core/error/api_exception.dart';

class AjusteInventarioRemoteDataSource {
  final Dio _dio;

  AjusteInventarioRemoteDataSource(this._dio);

  Future<List<AjusteInventario>> getAjustes() async {
    try {
      final response = await _dio.get('/ajustes-inventario/');
      final data = (response.data is Map<String, dynamic> && (response.data as Map<String, dynamic>).containsKey('results'))
          ? (response.data as Map<String, dynamic>)['results'] as List<dynamic>
          : response.data as List<dynamic>;
      return data.map((json) => AjusteInventario.fromJson(json)).toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<AjusteInventario> createAjuste(AjusteInventario ajuste) async {
    try {
      final response = await _dio.post(
        '/ajustes-inventario/',
        data: ajuste.toJson(),
      );
      return AjusteInventario.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<AjusteInventario> updateAjuste(AjusteInventario ajuste) async {
    try {
      final response = await _dio.put(
        '/ajustes-inventario/${ajuste.id}/',
        data: ajuste.toJson(),
      );
      return AjusteInventario.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<void> deleteAjuste(int id) async {
    try {
      await _dio.delete('/ajustes-inventario/$id/');
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}




final ajusteInventarioDatasourceProvider = Provider<AjusteInventarioRemoteDataSource>((ref) {
  return AjusteInventarioRemoteDataSource(ref.watch(dioProvider));
});
