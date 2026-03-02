import 'package:chat/features/auth/data/model/signup_request.dart';
import 'package:chat/features/auth/data/model/user.dart';

abstract class AuthRepository {
  Future<UserModel> login(String email, String password);
  Future<UserModel> signup(SignupRequest request);
}

class AuthRepositoryImpl implements AuthRepository {
  @override
  Future<UserModel> login(String email, String password) => throw UnimplementedError();
  
  @override
  Future<UserModel> signup(SignupRequest request) => throw UnimplementedError();
  }
