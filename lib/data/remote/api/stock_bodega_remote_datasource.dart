import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/error/api_exception.dart';
import 'package:flutter_inventario_app/domain/model/stock_bodega.dart';
import 'dio_client.dart';

class StockBodegaRemoteDataSource {
  final Dio dio;
  StockBodegaRemoteDataSource(this.dio);

  Future<List<StockBodega>> getAllStock({String? bodegaId, String? productoId}) async {
    try {
      final queryParams = <String, dynamic>{};
      if (bodegaId != null) queryParams['bodega'] = bodegaId;
      if (productoId != null) queryParams['producto'] = productoId;

      final response = await dio.get('/stocks-bodegas/', queryParameters: queryParams);
      final data = (response.data is Map<String, dynamic> && (response.data as Map<String, dynamic>).containsKey('results'))
          ? (response.data as Map<String, dynamic>)['results'] as List<dynamic>
          : response.data as List<dynamic>;
      return data.map((j) => StockBodega.fromJson(j)).toList();
    } on DioException catch (e) { throw ApiException('Error obteniendo stock: ${e.message}'); }
  }

  Future<StockBodega> updateStock(StockBodega stock) async {
    try {
      final response = await dio.put('/stocks-bodegas/${stock.id}/', data: stock.toJson());
      return StockBodega.fromJson(response.data);
    } on DioException catch (e) { throw ApiException('Error actualizando stock: ${e.message}'); }
  }
}

final stockBodegaRemoteDataSourceProvider = Provider((ref) => StockBodegaRemoteDataSource(ref.watch(dioProvider)));




final stockBodegaDatasourceProvider = Provider<StockBodegaRemoteDataSource>((ref) {
  return StockBodegaRemoteDataSource(ref.watch(dioProvider));
});
