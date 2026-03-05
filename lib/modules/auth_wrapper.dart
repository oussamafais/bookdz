import 'package:bookdz/screens/auth_gate.dart';
import 'package:bookdz/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthWrapper extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return StreamBuilder(
      stream: Supabase.instance.client.auth.onAuthStateChange,
      builder: (context, snapshot) {

        final session = Supabase.instance.client.auth.currentSession;

        if (session == null) {
          return LoginScreen();
        }

        return AuthGate();
      },
    );
  }
}
