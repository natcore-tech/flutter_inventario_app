import 'package:flutter_inventario_app/data/remote/api/user_remote_datasource.dart';
import 'package:flutter_inventario_app/domain/model/user.dart';

abstract class UserRepository {
  Future<PaginatedUsers> getUsers({String? search, bool? isStaff, bool? isActive});
  Future<User>                 createUser(Map<String, dynamic> payload);
  Future<User>                 updateUser(int id, Map<String, dynamic> payload);
  Future<void>                 deleteUser(int id);
  Future<bool>                 toggleActive(int id);
  Future<Map<String, dynamic>> getStats();
  Future<Map<String, dynamic>> sendNotification({
    required String subject,
    required String message,
    int? userId,
  });
}
