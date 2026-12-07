
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:bus_ticket_app/screens/main_shell.dart';
import './AuthScreen.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  late Future<bool> authFuture;

  @override
  void initState() {
    super.initState();
    authFuture = checkAuth();
  }

  Future<bool> checkAuth() async {
    final prefs = await SharedPreferences.getInstance();

    final userId = prefs.getString('userId');
    final token = prefs.getString('token');

    return userId != null &&
        userId.isNotEmpty &&
        token != null &&
        token.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: authFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.data == true) {
          return const MainShell();
        }

        return const AuthScreen();
      },
    );
  }
}
