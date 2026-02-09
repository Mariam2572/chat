import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:chat/features/auth/data/repository/user_repo.dart';
import 'package:chat/features/auth/data/model/user.dart';
import 'package:chat/core/Error/error_handler.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  final UserRepository _userRepository;
  UserCubit(this._userRepository) : super(UserState.initial());
  
  Future<void> login(String email, String password) async {
    emit(state.copyWith(state: UserStatus.loading));
    try {
      final user = await _userRepository.login(email, password);
      emit(state.copyWith(state: UserStatus.success, user: user));
      log('Login successful for user: ${user.email}');
    } on FirebaseFailure catch (e) {
      emit(state.copyWith(state: UserStatus.error, errorMessage: e.errorMessage));
      log('Login failed: ${e.errorMessage}');
    } catch (e) {
      emit(state.copyWith(
          state: UserStatus.error, errorMessage: 'An unexpected error occurred'));
      log('Login failed: $e');
    }
  }
}
