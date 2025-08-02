import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:online_todo_app/pages/landing_page.dart';
import 'package:online_todo_app/pages/todo_page.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          // User is Logged in
          if (snapshot.hasData) {
            print('auth_gate: 로그인 되어있음');
            return TodoPage();
          }

          // User is Not Logged in
          else {
            print('auth_gate: 로그인 되어있지 않음');
            return LandingPage();
          }
        },
      ),
    );
  }
}
