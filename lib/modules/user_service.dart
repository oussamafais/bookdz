import 'package:supabase_flutter/supabase_flutter.dart';

class UserService {
  final supabase = Supabase.instance.client;

  // جلب بيانات المستخدم الحالي
  Future<Map<String, dynamic>?> getCurrentUserData() async {
    final user = supabase.auth.currentUser;
    if (user == null) return null;

    final response = await supabase
        .from('users')
        .select('ename, email, coins, avatar_url, role')
        .eq('id', user.id)
        .maybeSingle();

    if (response == null) {
      print('لا توجد بيانات للمستخدم: ${user.id}');
      return null;
    }

    return response;
  }

  // جلب جميع المستخدمين
  Future<List<Map<String, dynamic>>> getAllUsers() async {
    try {
      final response = await supabase
          .from('users')
          .select('*')
          .order('created_at', ascending: false);
      
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('❌ خطأ في جلب المستخدمين: $e');
      return [];
    }
  }

  // جلب مستخدم معين
  Future<Map<String, dynamic>?> getUserById(String id) async {
    try {
      final response = await supabase
          .from('users')
          .select()
          .eq('id', id)
          .maybeSingle();
      
      return response;
    } catch (e) {
      print('❌ خطأ في جلب المستخدم: $e');
      return null;
    }
  }

  // تحديث مستخدم
  Future<bool> updateUser(String id, Map<String, dynamic> data) async {
    try {
      await supabase
          .from('users')
          .update(data)
          .eq('id', id);
      return true;
    } catch (e) {
      print('❌ خطأ في تحديث المستخدم: $e');
      return false;
    }
  }

  // حذف مستخدم
  Future<bool> deleteUser(String id) async {
    try {
      await supabase
          .from('users')
          .delete()
          .eq('id', id);
      return true;
    } catch (e) {
      print('❌ خطأ في حذف المستخدم: $e');
      return false;
    }
  }
}