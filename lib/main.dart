import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task/feactures/auth/screens/login_screen.dart';
import 'package:task/feactures/auth/screens/profile_screen.dart';
import 'package:task/feactures/auth/state/auth_provider.dart';


void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) =>  AuthProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: "Provider Session Demo",
          theme: ThemeData(primarySwatch: Colors.blue),
          home: authProvider.isLoggedIn
              ? const ProfileScreen()
              : const LoginScreen(),
        );
      },
    );
  }
}
