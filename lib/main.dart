import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:productsapp/controller/auth_controller.dart';
import 'package:productsapp/controller/task_controller.dart';
import 'package:productsapp/firebase_options.dart';
import 'package:productsapp/view/auth/login_page.dart';
import 'package:productsapp/view/auth/register_page.dart';
import 'package:productsapp/view/home/Home_Screen.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseFirestore.instance.settings = const Settings(
    persistenceEnabled: true,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthController()),
        ChangeNotifierProvider(create: (_) => ItemProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        initialRoute: '/register',
        routes: {
          '/register': (context) => const RegisterPage(),
          '/home': (context) => const HomeScreen(),
          '/login': (context) => const LoginPage(),
        },
      ),
    );
  }
}
