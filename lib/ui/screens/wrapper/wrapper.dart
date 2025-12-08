import 'package:chat_app/ui/screens/bottom_navigation/bottom_navigation_screen.dart';
import 'package:chat_app/ui/screens/auth/login/login_screen.dart';
import 'package:chat_app/ui/screens/other/user_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:chat_app/core/services/database_service.dart';

class Wrapper extends StatelessWidget {
  final DatabaseService defaultDbService;
  final DatabaseService secondDbService;

  const Wrapper({
    super.key,
    required this.defaultDbService,
    required this.secondDbService,
  });

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        final user = snapshot.data;

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return const Center(child: Text("Something went wrong!"));
        }

        if (user == null) {
          return const LoginScreen();
        } else {
          userProvider.loadUser(user.uid);
          return BottomNavigationScreen(
            defaultDbService: defaultDbService,
            secondDbService: secondDbService,
          );
        }
      },
    );
  }
}
