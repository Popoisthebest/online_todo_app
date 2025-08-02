import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:online_todo_app/services/auth/auth_gate.dart';
import 'package:online_todo_app/services/auth/auth_service.dart';
import 'package:online_todo_app/services/firestore/firestore_service.dart';
import 'package:online_todo_app/theme/app_theme.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthService()),
        ChangeNotifierProvider(create: (_) => FirestoreService()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: appTheme,
        home: AuthGate(),
      ),
    );
  }
}
