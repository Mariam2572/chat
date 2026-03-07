import 'package:chat/core/services/firebase_auth_user_adapter.dart';
import 'package:chat/features/auth/data/model/signup_request.dart';
import 'package:chat/features/auth/data/model/user.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract interface class AuthRemoteServices {
  Future<UserModel> login(String email, String password);
  Future<UserModel> signup(SignupRequest request);
  Future<void> logout();
}

class AuthRemoteServicesImpl implements AuthRemoteServices {
  final FirebaseAuth _firebaseAuth;

  AuthRemoteServicesImpl({required FirebaseAuth firebaseAuth}) : _firebaseAuth = firebaseAuth;
  
  @override
  Future<UserModel> login(String email, String password) async {
    final firebaseuser = await _firebaseAuth.signInWithEmailAndPassword(
        email: email, password: password);
    final userAdapter = FirebaseAuthUserAdapter();
    if (firebaseuser.user == null) throw Exception('User not found');

    return userAdapter.adapt(firebaseuser.user!);
  }

  @override
  Future<UserModel> signup(SignupRequest request) async {
    final firebaseuser = await _firebaseAuth.createUserWithEmailAndPassword(
        email: request.email, password: request.password);
    final userAdapter = FirebaseAuthUserAdapter();
        await firebaseuser.user?.updateDisplayName('${request.firstName} ${request.lastName}');
      await firebaseuser.user?.reload();
    if (firebaseuser.user == null) throw Exception('User not found');

    return userAdapter.adapt(_firebaseAuth.currentUser!);
  }

  @override
  Future<void> logout() async {
    return await _firebaseAuth.signOut();
  }
}
