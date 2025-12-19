import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:lottie/lottie.dart';
import 'package:page_transition/page_transition.dart';
import 'package:tasky/core/colors/colors.dart';
import 'package:tasky/features/presentation/screens/login/login_screen.dart';
import 'package:tasky/features/presentation/screens/onboarding_screen.dart';
import 'package:tasky/features/presentation/screens/tasks_screen.dart';

class SplashScreen extends StatefulWidget {
  SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final box = GetStorage();
  bool isFirstTime = true;
  Widget nextScreen = LoginScreen();

  @override
  void initState() {
    super.initState();
    isFirstTime = box.read('isFirstTime') ?? true;
    bool isLoggedIn = FirebaseAuth.instance.currentUser != null;

    if (isFirstTime) {
      nextScreen = OnboardingScreen();
    } else if (isLoggedIn) {
      nextScreen = TasksScreen();
    } else {
      nextScreen = LoginScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      splash: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedDefaultTextStyle(
              child: Text("Taskly"),
              style: TextStyle(
                fontFamily: 'Spline Sans',
                color: Theme.of(context).textTheme.bodyLarge?.color,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
              duration: Duration(milliseconds: 4000),
            ),
            Lottie.asset(
              'assets/animation/Task.json',
              width: 300,
              height: 300,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),

      duration: 4000,
      splashIconSize: 500,
      splashTransition: SplashTransition.fadeTransition,
      pageTransitionType: PageTransitionType.fade,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      nextScreen: nextScreen,
    );
  }
}
