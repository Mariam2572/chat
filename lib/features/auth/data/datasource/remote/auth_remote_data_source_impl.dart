import 'package:chat/core/services/auth_remote_services.dart';
import 'package:chat/features/auth/data/datasource/remote/auth_remote_data_source.dart';
import 'package:chat/features/auth/data/model/signup_request.dart';
import 'package:chat/features/auth/data/model/user.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final AuthRemoteServices _authRemoteServices;
  AuthRemoteDataSourceImpl(this._authRemoteServices);
  @override
  Future<UserModel> login(String email, String password) {
    return _authRemoteServices.login(email, password);
  }

  @override
  Future<UserModel> signup(SignupRequest request) {
    return _authRemoteServices.signup(request);
  }

  @override
  Future<void> logout() {
    return _authRemoteServices.logout();
  }
}
