import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/data/remote/api/user_remote_datasource.dart';
import 'package:flutter_inventario_app/domain/repository/user_repository.dart';
import 'package:flutter_inventario_app/domain/model/user.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDatasource _datasource;

  UserRepositoryImpl(this._datasource);

  @override
  Future<PaginatedUsers> getUsers({String? search, bool? isStaff, bool? isActive}) => _datasource.getUsers(search: search, isStaff: isStaff, isActive: isActive);

  @override
  Future<User> createUser(Map<String, dynamic> payload) => _datasource.createUser(payload);

  @override
  Future<User> updateUser(int id, Map<String, dynamic> payload) => _datasource.updateUser(id, payload);

  @override
  Future<void> deleteUser(int id) => _datasource.deleteUser(id);

  @override
  Future<bool> toggleActive(int id) => _datasource.toggleActive(id);

  @override
  Future<Map<String, dynamic>> getStats() => _datasource.getStats();

  @override
  Future<Map<String, dynamic>> sendNotification({
    required String subject,
    required String message,
    int? userId,
  }) => _datasource.sendNotification(subject: subject, message: message, userId: userId);
}

final userRepositoryProvider = Provider<UserRepository>((ref) {
  final datasource = ref.watch(userDatasourceProvider);
  return UserRepositoryImpl(datasource);
});

