import 'package:flutter/material.dart';
//import 'package:project_sumaya04/auth/login_page.dart';
import 'package:project_sumaya04/auth/register_page.dart';
import 'package:project_sumaya04/homepage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
//import 'package:project_sumaya04/auth/auth_gate.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url:'https://mkzxstunivabbflrtkqe.supabase.co',
    anonKey:'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inlpam51aW5odmNqbXJtZGF0cmZvIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzcyMzAyODQsImV4cCI6MjA5MjgwNjI4NH0.NiQesVM_2sV3cSkAFh7JgVSPwscv9FKTy7n254Cirg0',

  );
  runApp(const MyApp());

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
     //home: AuthGate(),
     home:HomePage(),
   // home: LoginPage(),
   //home:RegisterPage(),
    );
  }
}
