import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tasky/core/colors/colors.dart';
import 'package:tasky/features/presentation/controller/cubit/registration_cubit/registration_cubit.dart';
import 'package:tasky/features/presentation/screens/tasks_screen.dart';
import 'package:tasky/features/presentation/widgets/button_widget.dart';
import 'package:tasky/features/presentation/widgets/text_form_field_widget.dart';
import 'package:tasky/features/presentation/widgets/text_widget.dart';

class RegistrationForm extends StatefulWidget {
  const RegistrationForm({super.key});

  @override
  State<RegistrationForm> createState() => _RegFormState();
}

class _RegFormState extends State<RegistrationForm> {
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();
  String? emailErrors;
  String? passwordErrors;
  String? confirmPassErrors;

  @override
  void dispose() {
    super.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegistrationCubit(),
      child: BlocConsumer<RegistrationCubit, RegistrationState>(
        listener: (context, state) {
          if (state is RegistrationSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: TextWidget(
                  text: 'Sign Up successful: ${state.userEmail}',
                  color: Colors.white,
                ),
                backgroundColor: Colors.green,
              ),
            );

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const TasksScreen()),
            );
          } else if (state is RegistrationError) {
            setState(() {
              emailErrors = state.emailError;
              passwordErrors = state.passwordError;
            });

            if (state.message != null && state.message!.isNotEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: TextWidget(
                    text: state.message!,
                    color: Colors.white,
                  ),
                  backgroundColor: Colors.red,
                ),
              );
            }
            if (_passwordController.text != _confirmController.text) {
              setState(() {
                confirmPassErrors = "Passwords don't match";
              });
            }
          }
        },
        builder: (context, state) {
          final isLoading = state is RegistrationLoading;

          return Form(
            key: formkey,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.6,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 0,
                  horizontal: 30,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  spacing: 10,
                  children: [
                    TextFormFieldWidget(
                      controler: _nameController,
                      hintText: 'Full name',
                    ),

                    TextFormFieldWidget(
                      controler: _emailController,
                      hintText: 'Email',
                      errorText: emailErrors,
                    ),

                    TextFormFieldWidget(
                      controler: _passwordController,
                      hintText: 'Password',
                      errorText: passwordErrors,
                    ),

                    TextFormFieldWidget(
                      controler: _confirmController,
                      hintText: 'Confirm Password',
                      errorText: confirmPassErrors,
                    ),

                    isLoading
                        ?  Center(
                            child: CircularProgressIndicator(
                              color: Theme.of(context).primaryColor,
                            ),
                          )
                        : ButtonWidget(
                            btntxt: 'Register',
                            onPressed: () {
                              if (formkey.currentState!.validate()) {
                                context.read<RegistrationCubit>().register(
                                  email: _emailController.text,
                                  password: _passwordController.text,
                                  name: _nameController.text,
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
