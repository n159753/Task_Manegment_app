import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:lottie/lottie.dart';
import 'package:tasky/core/colors/colors.dart';
import 'package:tasky/features/presentation/screens/login/login_screen.dart';
import 'package:tasky/features/presentation/widgets/appbar_widget.dart';
import 'package:tasky/features/presentation/widgets/button_widget.dart';
import 'package:tasky/features/presentation/widgets/text_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});
  final box = GetStorage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBarWidget(title: "Taskly"),

      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TextWidget(text: "Organize your day, achieve more"),
              Lottie.asset(
                'assets/animation/Task.json',
                width: 400,
                height: 600,
                fit: BoxFit.contain,
                repeat: true,
                animate: true,
              ),

              Spacer(),
              ButtonWidget(
                btntxt: "Get Started",
                onPressed: () {
                  box.write('isFirstTime', false);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
