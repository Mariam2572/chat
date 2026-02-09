abstract class Failure {
  final String errorMessage;
  Failure(this.errorMessage);
}

class FirebaseFailure extends Failure {
  FirebaseFailure({required String errMessage}) : super(errMessage);
  factory FirebaseFailure.fromFirebaseException({required String code}) {
    switch (code) {
      // Firebase Auth errors
      case 'weak-password':
        return FirebaseFailure(
          errMessage: 'The password provided is too weak.',
        );
      case 'email-already-in-use':
        return FirebaseFailure(
          errMessage: 'The account already exists for that email.',
        );
      case 'user-not-found':
        return FirebaseFailure(
          errMessage: 'No user found for that email.',
        );
      case 'wrong-password':
        return FirebaseFailure(
          errMessage: 'Wrong password provided for that user.',
        );
      case 'invalid-email':
        return FirebaseFailure(
          errMessage: 'The email address is not valid.',
        );
      case 'user-disabled':
        return FirebaseFailure(
          errMessage: 'This user account has been disabled.',
        );
      case 'too-many-requests':
        return FirebaseFailure(
          errMessage: 'Too many requests. Please try again later.',
        );
      case 'operation-not-allowed':
        return FirebaseFailure(
          errMessage: 'This operation is not allowed.',
        );

      case 'permission-denied':
        return FirebaseFailure(
          errMessage: 'You do not have permission to perform this action.',
        );
      case 'unavailable':
        return FirebaseFailure(
          errMessage: 'Service is currently unavailable. Please try again.',
        );
      case 'cancelled':
        return FirebaseFailure(
          errMessage: 'Operation was cancelled.',
        );

      case 'network-request-failed':
        return FirebaseFailure(
          errMessage: 'Network error. Please check your connection.',
        );
      case 'invalid-credential':
        return FirebaseFailure(
          errMessage: 'Incorrect email or password.',
        );

      default:
        return FirebaseFailure(
          errMessage: 'An error occurred. Please try again.',
        );
    }
  }
}
