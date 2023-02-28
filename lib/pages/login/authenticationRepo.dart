import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:ngokraft/pages/Home/HomeScreen.dart';

import 'loginpage/login_page.dart';


class AuthenticationRepository extends GetxController{
  static AuthenticationRepository get instance => Get.find();

  //variables
  final _auth = FirebaseAuth.instance;
  late final Rx<User?> firebaseUser;

  @override
  void onReady() {
    firebaseUser = Rx<User?>(_auth.currentUser);
    firebaseUser.bindStream(_auth.userChanges());
    ever(firebaseUser, _setInitialScreen);
  }

  _setInitialScreen(User? user) {
    user == null ? Get.offAll(() => LoginPage()): Get.offAll(() => HomeScreen());
  }

  Future<void> createUserWithEmailAndPassword(String email, String password) async {
    try{
    await _auth.createUserWithEmailAndPassword(email: email, password: password);

    } on FirebaseAuthException catch(e){
    } catch(_){}
  }

  Future<void> loginWithEmailAndPassword(String email, String password) async {
    try{
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      firebaseUser.value != null ? Get.offAll(() => HomeScreen()) : Get.to(() => LoginPage());

    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        throw Exception('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        throw Exception('Wrong password provided for that user.');
      } else {
        throw Exception(e.message);
      }
    } catch (e) {
      throw Exception('Error during sign in: ${e.toString()}');
    }
  }

  Future<void> logout() async => await _auth.signOut();
}