import 'package:chat/features/auth/data/model/user.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:chat/core/Error/error_handler.dart';

abstract class UserRepository {
  Future<UserModel> login(String email, String password);
}

class UserRepositoryImpl implements UserRepository {
  @override
  Future<UserModel> login(String email, String password) async {
    try {
      final credential = await firebase_auth.FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);

      final firebaseUser = credential.user;
      if (firebaseUser == null) {
        throw FirebaseFailure.fromFirebaseException(code: 'user-not-found');
      }

      return UserModel(
        uesrId: firebaseUser.uid,
        firstName: null,
        lastName: null,
        email: firebaseUser.email,
        phoneNumber: firebaseUser.phoneNumber,
      );
    } on firebase_auth.FirebaseAuthException catch (e) {
      throw FirebaseFailure.fromFirebaseException(code: e.code);
    } catch (e) {
      throw FirebaseFailure(errMessage: 'An unexpected error occurred');
    }
  }
}
