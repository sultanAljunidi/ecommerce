import 'package:ecommerce/core/local/local_storage_service.dart';
import 'package:ecommerce/core/local/user_data.dart';
import 'package:ecommerce/core/theam/app_images.dart';
import 'package:ecommerce/featchers/Login/model/login_response_model.dart';
import 'package:ecommerce/featchers/nav_bar/nav_bar_view.dart';
import 'package:ecommerce/featchers/welcome/view/welcome_page.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    _goToLogin();
  }

  void _goToLogin() {
    Future.delayed(const Duration(seconds: 5)).then((_) async {
      final isLogin = await LocalStorageService.instance.getUserIsLogin();
      if (!mounted) return;

      if (isLogin) {
        LoginResponseModel userData =
            await LocalStorageService.instance.getUserData();
        UserDataService.setUserData(userData);

        if (context.mounted) {
          Navigator.pushReplacement(
              context, MaterialPageRoute(builder: (_) => const NavBarView()));
        }
      } else {
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (_) => const WelcomePage()));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image (your uploaded design)
          SizedBox.expand(
            child: Image.asset(
              'assets/png/splash2.webp', // Replace with the actual image path
              fit: BoxFit.fitHeight, // Adjust as needed
            ),
          ),
          // Overlay content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 48),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 20,
                  ),
                  const Text(
                    'Welcome Back!',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Lottie.asset(
                    AppImages.welcomeLogo,
                    width: MediaQuery.of(context).size.width,
                  ),
                  Text(
                    'Loading...',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Enter personal details to your\nemployee account',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
