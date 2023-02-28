class SignUpWithEmailAndPasswordFailure implements Exception {
  final String message;

  SignUpWithEmailAndPasswordFailure({this.message = 'Sign up with email and password failed'});

  factory SignUpWithEmailAndPasswordFailure.code(String code) {
    String message = '';
    switch (code) {
      case 'invalid-email':
        message = 'Invalid email address';
        break;
      case 'email-already-in-use':
        message = 'Email address is already in use';
        break;
      case 'weak-password':
        message = 'Password is too weak';
        break;
      default:
        message = 'Sign up with email and password failed';
        break;
    }
    return SignUpWithEmailAndPasswordFailure(message: message);
  }
}




