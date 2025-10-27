
import '../core/api_services.dart';
import '../main.dart';
import '../models/user_model/user_model.dart';

class AuthRepository {
  final ApiService api;
  AuthRepository(this.api);

  Future<UserModel?> login(String email, String password) async {
    print('request ${(
      '$apiBase/users',
      queryParameters: {'email': email, 'password': password}
    )}');
    final resp = await api.get('$apiBase/users',
        queryParameters: {'email': email, 'password': password});
    print('login response$resp');
    if (resp.statusCode == 403) {
      throw AccountSuspendedException();
    } else if (resp.statusCode == 200 && (resp.data as List).isNotEmpty) {
      return UserModel.fromJson(resp.data[0]);
    }
    return null;
  }

  Future<bool> resetPassword(String email) async {
    final resp = await api.post('/passwordResets',
        {'email': email, 'requestedAt': DateTime.now().toIso8601String()});
    print('response of resetPassword $resp');
    return resp.statusCode == 201 || resp.statusCode == 200;
  }
}


class AccountSuspendedException implements Exception {}
