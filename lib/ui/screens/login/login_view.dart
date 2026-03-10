import 'package:flutter/material.dart';
import 'package:mvvm_sec/constants/app_colors.dart';
import 'package:mvvm_sec/ui/screens/login/login_vewmodel.dart';
import 'package:mvvm_sec/ui/tools/screen_size.dart';
import 'package:mvvm_sec/ui/tools/blur_background.dart';
import 'package:stacked/stacked.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<LoginVewmodel>.reactive(
      viewModelBuilder: () => LoginVewmodel(),
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: Palette.scaffoldBackgroundColor,
          body: Stack(
            children: [
              SafeArea(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: ScreenSize.getWidth(24),
                  ),
                  child: Container(
                    height: ScreenSize.height,

                    child: Form(
                      key: viewModel.formkey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: ScreenSize.getheight(80)),
                          Text(
                            "Welcome Back",
                            style: TextStyle(
                              fontSize: ScreenSize.getWidth(28),
                              fontWeight: FontWeight.bold,
                              color: Palette.primary,
                            ),
                          ),
                          SizedBox(height: ScreenSize.getheight(8)),
                          Text(
                            "Log in to your account",
                            style: TextStyle(
                              fontSize: ScreenSize.getWidth(16),
                              color: Palette.discription_text,
                            ),
                          ),
                          SizedBox(height: ScreenSize.getheight(40)),
                          TextFormField(
                            controller: viewModel.emailcontroller,
                            validator: viewModel.isvalidemail,
                            keyboardType: TextInputType.emailAddress,
                            decoration: InputDecoration(
                              labelText: "Email",
                              hintText: "Enter your email",
                              filled: true,
                              fillColor: Colors.white.withOpacity(0.8),
                              prefixIcon: const Icon(Icons.email_outlined),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  ScreenSize.getWidth(12),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: ScreenSize.getheight(20)),
                          TextFormField(
                            controller: viewModel.passwordController,
                            validator: viewModel.isValidPassword,
                            obscureText: !viewModel.isPasswordVisible,
                            decoration: InputDecoration(
                              labelText: "Password",
                              hintText: "Enter your password",
                              filled: true,
                              fillColor: Colors.white.withOpacity(0.8),
                              prefixIcon: const Icon(Icons.lock_outline),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  viewModel.isPasswordVisible
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                ),
                                onPressed: viewModel.togglePasswordVisibility,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  ScreenSize.getWidth(12),
                                ),
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: viewModel.navigateToForgotPassword,
                              child: const Text(
                                "Forgot Password?",
                                style: TextStyle(
                                  color: Palette.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: ScreenSize.getheight(20)),
                          SizedBox(
                            width: double.infinity,
                            height: ScreenSize.getheight(50),
                            child: ElevatedButton(
                              onPressed: viewModel.login,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Palette.primary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    ScreenSize.getWidth(12),
                                  ),
                                ),
                              ),
                              child: Text(
                                "Login",
                                style: TextStyle(
                                  fontSize: ScreenSize.getWidth(16),
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: ScreenSize.getheight(20)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                "Don't have an account? ",
                                style: TextStyle(
                                  color: Palette.discription_text,
                                ),
                              ),
                              GestureDetector(
                                onTap: viewModel.navigateToSignUp,
                                child: const Text(
                                  "Sign Up",
                                  style: TextStyle(
                                    color: Palette.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              viewModel.isBusy
                  ? Positioned.fill(
                      child: BlurBackground(
                        child: Container(
                          color: Color(0x30000000),
                          child: Center(
                            child: CircularProgressIndicator.adaptive(),
                          ),
                        ),
                        blur: 10.0,
                      ),
                    )
                  : SizedBox(),
            ],
          ),
        );
      },
    );
  }
}
