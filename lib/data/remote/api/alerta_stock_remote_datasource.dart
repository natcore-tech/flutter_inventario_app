import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/error/api_exception.dart';
import 'package:flutter_inventario_app/domain/model/alerta_stock_minimo.dart';
import 'dio_client.dart';

class AlertaStockRemoteDataSource {
  final Dio dio;
  AlertaStockRemoteDataSource(this.dio);

  Future<List<AlertaStockMinimo>> getAlertas() async {
    try {
      final response = await dio.get('/alertas-stock/');
      final data = (response.data is Map<String, dynamic> && (response.data as Map<String, dynamic>).containsKey('results'))
          ? (response.data as Map<String, dynamic>)['results'] as List<dynamic>
          : response.data as List<dynamic>;
      return data.map((j) => AlertaStockMinimo.fromJson(j)).toList();
    } on DioException catch (e) { throw ApiException('Error obteniendo alertas: ${e.message}'); }
  }

  Future<AlertaStockMinimo> createAlerta(AlertaStockMinimo alerta) async {
    try {
      final response = await dio.post('/alertas-stock/', data: alerta.toJson());
      return AlertaStockMinimo.fromJson(response.data);
    } on DioException catch (e) { throw ApiException('Error al crear alerta: ${e.message}'); }
  }

  Future<AlertaStockMinimo> updateAlerta(AlertaStockMinimo alerta) async {
    try {
      final response = await dio.put('/alertas-stock/${alerta.id}/', data: alerta.toJson());
      return AlertaStockMinimo.fromJson(response.data);
    } on DioException catch (e) { throw ApiException('Error al actualizar alerta: ${e.message}'); }
  }
}

final alertaStockRemoteDataSourceProvider = Provider((ref) => AlertaStockRemoteDataSource(ref.watch(dioProvider)));




final alertaStockDatasourceProvider = Provider<AlertaStockRemoteDataSource>((ref) {
  return AlertaStockRemoteDataSource(ref.watch(dioProvider));
});
