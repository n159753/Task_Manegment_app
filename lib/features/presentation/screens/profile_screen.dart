import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tasky/core/colors/colors.dart';
import 'package:tasky/features/presentation/screens/login/login_screen.dart';
import 'package:tasky/features/presentation/widgets/appbar_widget.dart';
import 'package:tasky/features/presentation/widgets/navbar.widget.dart';
import 'package:tasky/features/presentation/widgets/button_widget.dart';
import 'package:tasky/features/presentation/widgets/text_widget.dart';
import 'package:tasky/features/presentation/screens/tasks_screen.dart';

class ProfileScreen extends StatefulWidget {

  const ProfileScreen({super.key,});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String name = '';
  String email = '';
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .get();

    if (doc.exists) {
      final data = doc.data() as Map<String, dynamic>;
      setState(() {
        name = data['name'];
        email = data['email'];
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBarWidget(
        title: "Profile",
      ),
      body: isLoading
          ?  Center(
              child: CircularProgressIndicator(color: Theme.of(context).primaryColor),
            )
          : Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidget(
                    text: 'Name',
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Theme.of(context).textTheme.bodyLarge?.color,
                  ),
                  const SizedBox(height: 8),
                  TextWidget(text: name, fontSize: 16, color: Theme.of(context).textTheme.bodyLarge?.color),
                  const SizedBox(height: 20),
                  TextWidget(
                    text: 'Email',
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Theme.of(context).textTheme.bodyLarge?.color,
                  ),
                  const SizedBox(height: 8),
                  TextWidget(text: email, fontSize: 16, color: Theme.of(context).textTheme.bodyLarge?.color),
                  const Spacer(),

                  Center(
                    child: ButtonWidget(
                      btntxt: "Log Out",
                      onPressed: () async {
                        await FirebaseAuth.instance.signOut();
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (_) => LoginScreen()),
                          (route) => false,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
      bottomNavigationBar: NavbarWidget(
        currentIndex: 1,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const TasksScreen()),
              (route) => false,
            );
          }
        },
      ),
    );
  }
}
