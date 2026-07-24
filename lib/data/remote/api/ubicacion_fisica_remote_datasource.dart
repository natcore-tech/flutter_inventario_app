import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/error/api_exception.dart';
import 'package:flutter_inventario_app/domain/model/ubicacion_fisica.dart';
import 'dio_client.dart';

class UbicacionFisicaRemoteDataSource {
  final Dio dio;
  UbicacionFisicaRemoteDataSource(this.dio);

  Future<List<UbicacionFisica>> getUbicaciones() async {
    try {
      final response = await dio.get('/ubicaciones/');
      final data = (response.data is Map<String, dynamic> && (response.data as Map<String, dynamic>).containsKey('results'))
          ? (response.data as Map<String, dynamic>)['results'] as List<dynamic>
          : response.data as List<dynamic>;
      return data.map((j) => UbicacionFisica.fromJson(j)).toList();
    } on DioException catch (e) { throw ApiException('Error obteniendo ubicaciones: ${e.message}'); }
  }

  Future<Map<String, dynamic>> verificarDisponibilidad(String id) async {
    try {
      final response = await dio.get('/ubicaciones/$id/disponibilidad/');
      return response.data as Map<String, dynamic>;
    } on DioException catch (e) { throw ApiException('Error al verificar disponibilidad: ${e.message}'); }
  }

  Future<UbicacionFisica> createUbicacion(UbicacionFisica ubicacion) async {
    try {
      final response = await dio.post('/ubicaciones/', data: ubicacion.toJson());
      return UbicacionFisica.fromJson(response.data);
    } on DioException catch (e) { throw ApiException('Error al crear ubicación: ${e.message}'); }
  }

  Future<UbicacionFisica> updateUbicacion(UbicacionFisica ubicacion) async {
    try {
      final response = await dio.put('/ubicaciones/${ubicacion.id}/', data: ubicacion.toJson());
      return UbicacionFisica.fromJson(response.data);
    } on DioException catch (e) { throw ApiException('Error al actualizar ubicación: ${e.message}'); }
  }

  Future<void> deleteUbicacion(String id) async {
    try {
      await dio.delete('/ubicaciones/$id/');
    } on DioException catch (e) { throw ApiException('Error al eliminar: ${e.message}'); }
  }
}

final ubicacionFisicaRemoteDataSourceProvider = Provider((ref) => UbicacionFisicaRemoteDataSource(ref.watch(dioProvider)));




final ubicacionFisicaDatasourceProvider = Provider<UbicacionFisicaRemoteDataSource>((ref) {
  return UbicacionFisicaRemoteDataSource(ref.watch(dioProvider));
});
