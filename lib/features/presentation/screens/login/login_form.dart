import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tasky/core/colors/colors.dart';
import 'package:tasky/features/presentation/controller/cubit/login_cubit/login_cubit.dart';
import 'package:tasky/features/presentation/screens/tasks_screen.dart';
import 'package:tasky/features/presentation/widgets/button_widget.dart';
import 'package:tasky/features/presentation/widgets/text_form_field_widget.dart';
import 'package:tasky/features/presentation/widgets/text_widget.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _RegFormState();
}

class _RegFormState extends State<LoginForm> {
  final _formkey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String? emailErrors;
  String? passwordErrors;

  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is LoginError) {
            setState(() {
              emailErrors = state.emailError;
              passwordErrors = state.passwordError;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: TextWidget(
                  text: state.message ?? "",
                  color: Colors.white,
                ),

                backgroundColor: Colors.red,
              ),
            );
          } else if (state is LoginSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: TextWidget(
                  text: 'Login Successful!',
                  color: Colors.white,
                ),
                backgroundColor: Colors.green,
              ),
            );
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const TasksScreen()),
            );
          }
        },
        builder: (context, state) {
          String? emailError;
          String? passwordError;
          final isLoading = state is LoginLoading;
          if (state is LoginError) {
            emailError = state.emailError;
            passwordError = state.passwordError;
          }
          return Form(
            key: _formkey,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.5,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 0,
                  horizontal: 30,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  spacing: 10,
                  children: [
                    Spacer(flex: 1),

                    TextFormFieldWidget(
                      controler: _emailController,
                      hintText: 'Email',
                      errorText: emailError,
                    ),

                    TextFormFieldWidget(
                      isPassword: true,

                      controler: _passwordController,
                      hintText: 'Password',
                      errorText: passwordError,
                    ),

                    GestureDetector(
                      onTap: ()
                                          async {
                      final email = _emailController.text.trim();
                      if (email.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Please enter your email"),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }

                      try {
                        await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: TextWidget(text: "Reset link sent to your email"),
                            backgroundColor: Colors.green,
                          ),
                        );
                      } on FirebaseAuthException catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: TextWidget(text: "Error: ${e.message}"),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    
                      },
                      child: TextWidget(text: "Forgot Password?",fontSize: 16,)),

                    isLoading
                        ?  Center(
                            child: CircularProgressIndicator(
                              color:  Theme.of(context).primaryColor,
                            ),
                          )
                        : ButtonWidget(
                            btntxt: "Log In",
                            onPressed: () {
                              if (_formkey.currentState!.validate()) {
                                context.read<LoginCubit>().login(
                                  email: _emailController.text,
                                  password: _passwordController.text,
                                );
                              }
                            },
                          ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
