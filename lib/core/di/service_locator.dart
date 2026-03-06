import 'package:chat/core/services/auth_remote_services.dart';
import 'package:chat/core/services/cache_service.dart';
import 'package:chat/core/services/remote_data_base_service.dart';
import 'package:chat/features/auth/data/datasource/local/auth_local_data_source.dart';
import 'package:chat/features/auth/data/datasource/local/auth_local_data_source_impl.dart';
import 'package:chat/features/auth/data/datasource/remote/auth_remote_data_base.dart';
import 'package:chat/features/auth/data/datasource/remote/auth_remote_data_source.dart';
import 'package:chat/features/auth/data/datasource/remote/auth_remote_data_source_impl.dart';
import 'package:chat/features/auth/data/repository/auth_repo_impl.dart';
import 'package:chat/features/auth/data/repository/auth_repo.dart';
import 'package:chat/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

init() async {
  sl.registerLazySingleton<AuthRemoteServices>(() => AuthRemoteServicesImpl(
        firebaseAuth: FirebaseAuth.instance,
      ));
  sl.registerLazySingleton<CacheService>(() => CacheServiceImpl());
  sl.registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<AuthLocalDataSource>(
      () => AuthLocalDataSourceImpl(sl()));
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(
      dataSource: sl(), localDataSource: sl(), remoteDataBase: sl()));
  sl.registerLazySingleton<AuthRemoteDataBase>(
      () => AuthRemoteDataBaseImpl(sl()));

  sl.registerFactory(() => AuthCubit(sl()));
  sl.registerLazySingleton<RemoteDataBaseService>(
      () => RemoteDataBaseServiceImpl(FirebaseFirestore.instance));
}
