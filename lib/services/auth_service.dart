/// Placeholder authentication service.
///
/// The prototype states: "Connect Firebase Authentication during Flutter
/// implementation." To do that, add `firebase_auth`, run `flutterfire
/// configure`, and replace the body of [signIn] / [signOut]:
///
/// ```dart
/// await FirebaseAuth.instance.signInWithEmailAndPassword(
///   email: email, password: password);
/// ```
class AuthService {
  AuthService._();
  static final AuthService instance = AuthService._();

  Future<void> signIn({required String email, required String password}) async {
    await Future<void>.delayed(const Duration(milliseconds: 700));
  }

  Future<void> signOut() async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
  }
}
