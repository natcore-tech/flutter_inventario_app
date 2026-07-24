import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/error/api_exception.dart';
import 'package:flutter_inventario_app/domain/model/bodega.dart';
import 'package:flutter_inventario_app/domain/model/stock_bodega.dart';
import 'dio_client.dart';

class BodegaRemoteDataSource {
  final Dio dio;
  BodegaRemoteDataSource(this.dio);

  Future<List<Bodega>> getBodegas() async {
    try {
      final response = await dio.get('/bodegas/');
      final data = (response.data is Map<String, dynamic> && (response.data as Map<String, dynamic>).containsKey('results'))
          ? (response.data as Map<String, dynamic>)['results'] as List<dynamic>
          : response.data as List<dynamic>;
      return data.map((j) => Bodega.fromJson(j)).toList();
    } on DioException catch (e) { throw ApiException('Error obteniendo bodegas: ${e.message}'); }
  }

  // Llama al endpoint custom @action(detail=True, methods=['get'], url_path='inventario')
  Future<List<StockBodega>> getInventarioBodega(String id) async {
    try {
      final response = await dio.get('/bodegas/$id/inventario/');
      final data = (response.data is Map<String, dynamic> && (response.data as Map<String, dynamic>).containsKey('results'))
          ? (response.data as Map<String, dynamic>)['results'] as List<dynamic>
          : response.data as List<dynamic>;
      return data.map((j) => StockBodega.fromJson(j)).toList();
    } on DioException catch (e) { throw ApiException('Error obteniendo inventario: ${e.message}'); }
  }

  Future<Bodega> createBodega(Bodega bodega) async {
    try {
      final response = await dio.post('/bodegas/', data: bodega.toJson());
      return Bodega.fromJson(response.data);
    } on DioException catch (e) { throw ApiException('Error al crear bodega: ${e.message}'); }
  }

  Future<Bodega> updateBodega(Bodega bodega) async {
    try {
      final response = await dio.put('/bodegas/${bodega.id}/', data: bodega.toJson());
      return Bodega.fromJson(response.data);
    } on DioException catch (e) { throw ApiException('Error al actualizar bodega: ${e.message}'); }
  }

  Future<void> deleteBodega(String id) async {
    try {
      await dio.delete('/bodegas/$id/');
    } on DioException catch (e) {
      if (e.response?.statusCode == 400) throw ApiException('No se puede eliminar bodega con stock.');
      throw ApiException('Error al eliminar: ${e.message}');
    }
  }
}

final bodegaRemoteDataSourceProvider = Provider((ref) => BodegaRemoteDataSource(ref.watch(dioProvider)));




final bodegaDatasourceProvider = Provider<BodegaRemoteDataSource>((ref) {
  return BodegaRemoteDataSource(ref.watch(dioProvider));
});
