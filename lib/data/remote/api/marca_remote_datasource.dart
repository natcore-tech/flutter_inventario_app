import 'package:flutter_inventario_app/data/remote/api/dio_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// lib/data/remote/api/marca_remote_datasource.dart

import 'package:dio/dio.dart';
import 'package:flutter_inventario_app/domain/model/marca.dart';
import '../../../core/error/api_exception.dart';

class MarcaRemoteDataSource {
  final Dio _dio;

  MarcaRemoteDataSource(this._dio);

  Future<List<Marca>> getMarcas() async {
    try {
      final response = await _dio.get('/marcas/');
      
      // Manejar la paginación (StandardPagination)
      List<dynamic> data;
      if (response.data is Map<String, dynamic> && response.data.containsKey('results')) {
        data = response.data['results'];
      } else {
        data = response.data as List; // Fallback por si en algún momento se quita la paginación
      }

      return data.map((json) => Marca.fromJson(json)).toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<Marca> createMarca(Marca marca) async {
    try {
      final response = await _dio.post(
        '/marcas/',
        data: marca.toJson(),
      );
      return Marca.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<Marca> updateMarca(Marca marca) async {
    try {
      final response = await _dio.put(
        '/marcas/${marca.id}/',
        data: marca.toJson(),
      );
      return Marca.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<void> deleteMarca(int id) async {
    try {
      await _dio.delete('/marcas/$id/');
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}




final marcaDatasourceProvider = Provider<MarcaRemoteDataSource>((ref) {
  return MarcaRemoteDataSource(ref.watch(dioProvider));
});
