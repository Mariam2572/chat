import 'package:bloc_test/bloc_test.dart';
import 'package:chat/core/Error/error_handler.dart';
import 'package:chat/features/auth/data/model/signup_request.dart';
import 'package:chat/features/auth/data/model/user.dart';
import 'package:chat/features/auth/data/repository/auth_repo.dart';
import 'package:chat/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(SignupRequest(
      email: '',
      password: '',
      firstName: '',
      lastName: '',
    ));
  });
  
  late AuthCubit authCubit;
  late MockAuthRepository mockAuthRepository;
  setUp(() {
    // Initialize any necessary dependencies or mocks here
    mockAuthRepository = MockAuthRepository();
    authCubit = AuthCubit(mockAuthRepository);
  });
  tearDown(() {
    authCubit.close();
  });
  group('login', (){
  blocTest(
    'emits [AuthStatus.loading , AuthStatus.success] when login is successful',
    build: () => authCubit,
    setUp: () => when(() => mockAuthRepository.login(any(), any())).thenAnswer(
      (_) async => UserModel(
          email: 'eamil@mail.com',
          firstName: 'firstName',
          lastName: 'lastName',
          phoneNumber: '1234567890',
          uesrId: 'userId'),
    ),
    act: (bloc) => bloc.login('email', 'password'),
    expect: () => [
        const AuthState(state: AuthStatus.loading, user: null, errorMessage: null),
      AuthState(
          state: AuthStatus.success,
          user: UserModel(
              email: 'eamil@mail.com',
          firstName: 'firstName',
          lastName: 'lastName',
          phoneNumber: '1234567890',
          uesrId: 'userId'),
          errorMessage: null),
    ],
  );
  blocTest(
    'emits [AuthStatus.loading , AuthStatus.error] when login fails with FirebaseFailure',
    build: () => authCubit,
    setUp: () => when(() => mockAuthRepository.login(any(), any())).thenThrow(
      FirebaseFailure(errMessage: 'Login Failed')),
    act: (bloc) => bloc.login('email', 'password'),
    expect: () => [
        const AuthState(state: AuthStatus.loading, user: null, errorMessage: null),
      const AuthState(state: AuthStatus.error, user: null, errorMessage: 'Login Failed'),
    ],
  );

  });
group('signup', (){
  blocTest(
    'emits [AuthStatus.loading , AuthStatus.success] when signup is successful',
    build: () => authCubit,
    setUp: () => when(() => mockAuthRepository.signup(any(),)).thenAnswer(
      (_) async => UserModel(
          email: 'eamil@mail.com',
          firstName: 'firstName',
          lastName: 'lastName',
          phoneNumber: '1234567890',
          uesrId: 'userId'),
    ),
    act: (bloc) => bloc.signup(SignupRequest(
      email: 'email',
      password: 'password',
      firstName: 'firstName',
      lastName: 'lastName',
    )),
    expect: () => [
        const AuthState(state: AuthStatus.loading, user: null, errorMessage: null),
      AuthState(
          state: AuthStatus.success,
          user: UserModel(
              email: 'eamil@mail.com',
          firstName: 'firstName',
          lastName: 'lastName',
          phoneNumber: '1234567890',
          uesrId: 'userId'),
          errorMessage: null),
    ],
  );
  blocTest(
    'emits [AuthStatus.loading , AuthStatus.error] when signup fails with FirebaseFailure',
    build: () => authCubit,
    setUp: () => when(() => mockAuthRepository.signup(any())).thenThrow(
      FirebaseFailure(errMessage: 'Signup Failed')),
    act: (bloc) => bloc.signup(SignupRequest(
      email: 'email',
      password: 'password',
      firstName: 'firstName',
      lastName: 'lastName',
    )),
    expect: () => [
        const AuthState(state: AuthStatus.loading, user: null, errorMessage: null),
      const AuthState(state: AuthStatus.error, user: null, errorMessage: 'Signup Failed'),
    ],
  );
});
}
