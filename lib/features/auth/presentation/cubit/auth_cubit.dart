import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:chat/features/auth/data/model/signup_request.dart';
import 'package:chat/features/auth/data/model/user.dart';

import 'package:chat/core/Error/error_handler.dart';
import 'package:chat/features/auth/data/repository/auth_repo.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:meta/meta.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _userRepository;
  AuthCubit(this._userRepository) : super(AuthState.initial());
   
   Future<void> getUser()async {
    final user = await _userRepository.getCurrentUser();
    if(user != null){
      emit(state.copyWith(state: AuthStatus.success, user: user));
    }else{
      emit(state.copyWith(state: AuthStatus.unauthenticated));
    }
   }
  Future<void> login(String email, String password) async {
    emit(state.copyWith(state: AuthStatus.loading));
    try {
      final user = await _userRepository.login(email, password);
      emit(state.copyWith(state: AuthStatus.success, user: user));

    } on FirebaseFailure catch (e) {
      emit(state.copyWith(state: AuthStatus.error, errorMessage: e.errorMessage));
      log('Login failed: ${e.errorMessage}');
    } catch (e) {
      emit(state.copyWith(
          state: AuthStatus.error, errorMessage: e.toString()));
      log('Login failed: $e');
    }
  }
  Future<void> signup(SignupRequest request) async {
    emit(state.copyWith(state: AuthStatus.loading));
    try {
      final user = await _userRepository.signup(request);
      emit(state.copyWith(state: AuthStatus.success, user: user));

    } on FirebaseFailure catch (e) {
      emit(state.copyWith(state: AuthStatus.error, errorMessage: e.errorMessage));
      log('Signup failed: ${e.errorMessage}');
    } catch (e) {
      emit(state.copyWith(
          state: AuthStatus.error, errorMessage: 'An unexpected error occurred'));
      log('Signup failed: $e');
    }
  }
  Future<void> logout() async {
    emit(state.copyWith(state: AuthStatus.loading));
    try {
      await _userRepository.logout();
      emit(state.copyWith(state: AuthStatus.unauthenticated, user: null));
    } on FirebaseFailure catch (e) {
      emit(state.copyWith(state: AuthStatus.error, errorMessage: e.errorMessage));
      log('Logout failed: ${e.errorMessage}');
    } catch (e) {
      emit(state.copyWith(
          state: AuthStatus.error, errorMessage: 'An unexpected error occurred'));
      log('Logout failed: $e');
    }
  }
}
