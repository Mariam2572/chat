part of 'auth_cubit.dart';
enum AuthStatus { initial, loading, success, error , unauthenticated }
extension AuthStatusX on AuthState{
  bool get isInitial => state == AuthStatus.initial;
  bool get isLoading => state == AuthStatus.loading;
  bool get isSuccess => state == AuthStatus.success;
  bool get isError => state == AuthStatus.error;
  bool get isUnauthenticated => state == AuthStatus.unauthenticated;
}
@immutable
 class AuthState extends Equatable {
   @override
  List<Object?> get props => [state, user, errorMessage];
  final AuthStatus state;
  final UserModel? user;
  final String errorMessage;

  const AuthState({
    this.state = AuthStatus.initial,
    this.user,
    this.errorMessage = '',
  });

  factory AuthState.initial() => const AuthState();

  AuthState copyWith({
    AuthStatus? state,
    UserModel? user,
    String? errorMessage,
  }) {
    return AuthState(
      state: state ?? this.state,
      user: user ?? this.user,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
 }
