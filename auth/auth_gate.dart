import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:project_sumaya04/auth/login_page.dart';
import 'package:project_sumaya04/homepage.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: Supabase.instance.client.auth.onAuthStateChange
    .map((event) => event.session?.user),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return HomePage(); // logged in
        } else {
          return LoginPage();// not logged in
        }
      },
    );
  }
}