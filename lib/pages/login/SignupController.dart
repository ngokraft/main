import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:ngokraft/pages/login/authenticationRepo.dart';

class SignUpController extends GetxController{
  static SignUpController get instance => Get.find();

  final userFullName = TextEditingController();
  final phoneNumber = TextEditingController();
  final password = TextEditingController();
  final userEmail = TextEditingController();


  void registerUser(String email, String password){
    AuthenticationRepository.instance.createUserWithEmailAndPassword(email, password);
  }
}