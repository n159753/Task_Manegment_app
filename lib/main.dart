import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:tasky/features/data/model/tasks_model.dart';
import 'package:tasky/features/presentation/screens/splash_screen.dart';
import 'package:tasky/firebase_options.dart';
import 'package:path_provider/path_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
    



  
      //     theme: ThemeData(
      //   scaffoldBackgroundColor: Colors.white,
      //   textTheme: const TextTheme(
      //     bodyMedium: TextStyle(color: Colors.black),
      //   ),
      // ),

      // darkTheme: ThemeData.dark().copyWith(
      //   scaffoldBackgroundColor: AppColors.backgroundColor,
      //   textTheme: const TextTheme(
      //     bodyMedium: TextStyle(color: Colors.white),
      //   ),

      // ),
      // themeMode:ThemeMode.light,
      home: SplashScreen(),
    );
  }
}
