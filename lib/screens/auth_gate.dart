import 'package:bookdz/screens/admin_page.dart';
import 'package:bookdz/screens/home_screen.dart';
import 'package:bookdz/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  /// ⭐ دالة التحقق من المستخدم وصلاحيته
  Future<Widget> _checkUserRole() async {
    final supabase = Supabase.instance.client;

    // التحقق من تسجيل الدخول
    final user = supabase.auth.currentUser;

    if (user == null) {
      return LoginScreen();
    }

    try {
      // جلب بيانات المستخدم من جدول users
      final userData = await supabase
          .from('users')
          .select('role')
          .eq('id', user.id)
          .single();

      print("✅ User role: ${userData['role']}");

      // التحقق من الصلاحية
      if (userData['role'] == 'admin') {
        return AdminMobileScreen();
      } else {
        return HomeScreen();
      }
    } catch (e) {
      print("❌ Error loading user role: $e");
      return LoginScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Widget>(
      future: _checkUserRole(),
      builder: (context, snapshot) {

        // أثناء التحميل
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(
                color: Color.fromRGBO(246, 55, 63, 1.000),
              ),
            ),
          );
        }

        // عند وجود خطأ
        if (snapshot.hasError) {
          return const Scaffold(
            body: Center(
              child: Text("حدث خطأ في تحميل البيانات"),
            ),
          );
        }

        // عند نجاح التحميل
        return snapshot.data!;
      },
    );
  }
}
