import 'package:flutter/material.dart';
import 'package:tasky/core/colors/colors.dart';
import 'package:tasky/features/presentation/screens/login/login_form.dart';
import 'package:tasky/features/presentation/screens/registeration/register_screen.dart';
import 'package:tasky/features/presentation/widgets/appbar_widget.dart';
import 'package:tasky/features/presentation/widgets/text_widget.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBarWidget(title: "Welcome to Taskly", fontsize: 25),

      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              LoginForm(),

              Spacer(),

              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RegisterationScreen(),
                    ),
                  );
                },
                child: TextWidget(text: "Create new account"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
