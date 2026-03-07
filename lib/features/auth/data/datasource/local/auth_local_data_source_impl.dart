import 'package:chat/core/services/cache_service.dart';
import 'package:chat/features/auth/data/datasource/local/auth_local_data_source.dart';
import 'package:chat/features/auth/data/model/user.dart';

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final CacheService _cacheService;
  AuthLocalDataSourceImpl(this._cacheService);

  @override
  Future<void> cacheUser(UserModel user) {
    return _cacheService.setString(userCacheKey, user.toJson());
  }
  
  @override
  Future<UserModel?> getCachedUser() async {
    final userJson =await _cacheService.getString(userCacheKey);
    if (userJson == null) return null;
    return UserModel.fromJson(userJson);
  }
  @override
  Future<void> removeUser() {
    return _cacheService.remove(userCacheKey);
  }
  
}
const String userCacheKey = 'cached_user';