import 'package:chat/core/services/remote_data_base_service.dart';
import 'package:chat/features/auth/data/model/user.dart';

abstract interface class AuthRemoteDataBase {
  Future<void> saveUser(UserModel user);
  Future<UserModel> getUser(String? userId);
}

class AuthRemoteDataBaseImpl implements AuthRemoteDataBase {
  final RemoteDataBaseService _remoteDataBaseService;
  AuthRemoteDataBaseImpl(this._remoteDataBaseService);
  @override
  Future<void> saveUser(UserModel user) async {
    await _remoteDataBaseService.set(
        'users/${user.userId}', user, (user) => user.toMap());
  }

  @override
  Future<UserModel> getUser(String? userId) async {
    return await _remoteDataBaseService.get('users/$userId', UserModel.fromMap);
  }
}
