import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_inventario_app/data/remote/api/auth_remote_datasource.dart';
import 'package:flutter_inventario_app/domain/repository/auth_repository.dart';
import 'package:flutter_inventario_app/domain/model/auth_models.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource _datasource;

  AuthRepositoryImpl(this._datasource);

  @override
  Future<LoggedUser> login(String username, String password) => _datasource.login(username, password);

  @override
  Future<LoggedUser> register(String username, String email, String password, String password2) => _datasource.register(username, email, password, password2);

  @override
  Future<void> logout() => _datasource.logout();

  @override
  Future<void> requestPasswordReset(String email) => _datasource.requestPasswordReset(email);

  @override
  Future<void> confirmPasswordReset({
    required String uid,
    required String token,
    required String newPassword,
    required String newPassword2,
  }) => _datasource.confirmPasswordReset(uid: uid, token: token, newPassword: newPassword, newPassword2: newPassword2);
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final datasource = ref.watch(authDatasourceProvider);
  return AuthRepositoryImpl(datasource);
});

