part of 'user_cubit.dart';
enum UserStatus { initial, loading, success, error }
extension UserStatusX on UserState{
  bool get isInitial => state == UserStatus.initial;
  bool get isLoading => state == UserStatus.loading;
  bool get isSuccess => state == UserStatus.success;
  bool get isError => state == UserStatus.error;
}
@immutable
 class UserState extends Equatable {
   @override
  List<Object?> get props => [state, user, errorMessage];
  final UserStatus state;
  final UserModel? user;
  final String? errorMessage;

  const UserState({
    this.state = UserStatus.initial,
    this.user,
    this.errorMessage,
  });

  factory UserState.initial() => const UserState();

  UserState copyWith({
    UserStatus? state,
    UserModel? user,
    String? errorMessage,
  }) {
    return UserState(
      state: state ?? this.state,
      user: user ?? this.user,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
 }
