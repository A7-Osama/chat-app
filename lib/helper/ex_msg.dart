enum AuthError {
  networkRequestFailed('There might be a network connection error'),
  invalidCredential('The password may be invalid for the given email'),
  userNotFound('No user found for that email. Please register first!'),
  wrongPassword('Incorrect password. Please try again!'),
  weakPassword('Password is weak, bruh!'),
  existedEmail('E-Mail already existed! Go and login, dude!'),
  invalidEmail('The email address is not valid. Please check and try again!'),
  unknownError('Something went wrong. Please try again later!'),
  succeeded('Succeeded!'),
  operationNotAllowed('email/password accounts are not enabled'),
  loggedIn('Logged in Successfully!');

  final String message;
  const AuthError(this.message);
}
