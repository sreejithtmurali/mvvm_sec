import 'package:flutter/cupertino.dart';
import 'package:mvvm_sec/app/app.router.dart';
import 'package:mvvm_sec/app/utils.dart';
import 'package:stacked/stacked.dart';

class LoginVewmodel extends BaseViewModel {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final formkey = GlobalKey<FormState>();

  bool isPasswordVisible = false;

  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    notifyListeners();
  }

  String? isvalidemail(String? value) {
    if (value == null || value.isEmpty) {
      return "Please enter your email";
    }
    final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegExp.hasMatch(value)) {
      return "Please enter a valid email";
    }
    return null;
  }

  String? isValidPassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Please enter your password";
    }
    if (value.length < 6) {
      return "Password must be at least 6 characters";
    }
    return null;
  }

  Future<void> login() async {
    if (formkey.currentState!.validate()) {
      setBusy(true);
      // login logic
      await Future.delayed(Duration(seconds: 3));
      print("Login successful");
      setBusy(false);
      navigationService.navigateTo(Routes.productView,arguments:ProductViewArguments(name: emailcontroller.text.trim()) );
    }
  }

  void navigateToSignUp() {
    // Navigate to signup logic
  }

  void navigateToForgotPassword() {
    // Navigate to forgot password logic
  }
}
