import 'package:chat/features/auth/data/model/user.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthUserAdapter {
  /// Converts a Firebase user to a [User] model.
  ///
  /// [firebaseUser] is the Firebase user to convert.
  ///
  /// Returns a [User] model with the user ID from the Firebase user.
  UserModel adapt(User firebaseUser) {
    return UserModel(
      userId: firebaseUser.uid,
      firstName: firebaseUser.displayName?.split(' ')[0],
      lastName: firebaseUser.displayName?.split(' ')[1],
      email: firebaseUser.email,
      phoneNumber: firebaseUser.phoneNumber,
    );
  }
}
