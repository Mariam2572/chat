import 'dart:developer';

import 'package:chat/features/auth/data/datasource/local/auth_local_data_source.dart';
import 'package:chat/features/auth/data/datasource/remote/auth_remote_data_base.dart';
import 'package:chat/features/auth/data/datasource/remote/auth_remote_data_source.dart';
import 'package:chat/features/auth/data/model/signup_request.dart';
import 'package:chat/features/auth/data/model/user.dart';
import 'package:chat/features/auth/data/repository/auth_repo.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _authRemoteDataSource;
  final AuthLocalDataSource _localDataSource;
  final AuthRemoteDataBase _authRemoteDataBase;

  AuthRepositoryImpl(
      {required AuthRemoteDataSource dataSource,
      required AuthLocalDataSource localDataSource,
      required AuthRemoteDataBase remoteDataBase})
      : _authRemoteDataSource = dataSource,
        _localDataSource = localDataSource,
        _authRemoteDataBase = remoteDataBase;

  @override
  Future<UserModel> login(String email, String password) async {
    final userCredential = await _authRemoteDataSource.login(email, password);
    final user = await _authRemoteDataBase.getUser(userCredential.userId);
  
    _localDataSource.cacheUser(user);
    return user;
  }

  @override
  Future<UserModel> signup(SignupRequest request) async {
    final user = await _authRemoteDataSource.signup(request);
    await _authRemoteDataBase.saveUser(user);
    await _localDataSource.cacheUser(user);
    return user;
  }

  @override
  Future<void> logout() async {
    Future.wait([
      _authRemoteDataSource.logout(),
      _localDataSource.removeUser(),
      
    ]);
  
  }
  
  @override
  Future<UserModel?> getCurrentUser() async {
    return await _localDataSource.getCachedUser();
  
  }
}
