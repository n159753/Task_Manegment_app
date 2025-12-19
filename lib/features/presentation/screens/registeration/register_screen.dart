import 'package:flutter/material.dart';
import 'package:tasky/core/colors/colors.dart';
import 'package:tasky/features/presentation/screens/login/login_screen.dart';
import 'package:tasky/features/presentation/screens/registeration/register_form.dart';
import 'package:tasky/features/presentation/widgets/appbar_widget.dart';
import '../../widgets/button_widget.dart';
import '../../widgets/text_widget.dart';

class RegisterationScreen extends StatelessWidget {
  const RegisterationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBarWidget(title: "Register"),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [
              RegistrationForm(),
              Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TextWidget(text: "Already have an account?  "),

                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size(0, 0),
                    ),
                    child: TextWidget(text: "Sign in"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
