import 'package:chat/features/auth/data/repository/auth_repo.dart';
import 'package:chat/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

init() async {
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl());
  sl.registerFactory(() => AuthCubit(sl()));

}