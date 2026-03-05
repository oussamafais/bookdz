// lib/modules/users_service.dart
import 'package:bookdz/modules/user_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class UsersService {
  final supabase = Supabase.instance.client;

  Future<List<UserModel>> getUsers() async {
    try {
      print('🔄 جاري جلب المستخدمين...');
      
      final response = await supabase
          .from('users')  // تأكد من اسم الجدول الصحيح
          .select()
          .order('id', ascending: false);

      print('✅ تم جلب ${response.length} مستخدم');
      
      // معالجة البيانات بأمان
      return (response as List)
          .map((item) {
            try {
              return UserModel.fromJson(item);
            } catch (e) {
              print('❌ خطأ في تحويل مستخدم: $e');
              print('📄 البيانات: $item');
              return null;
            }
          })
          .whereType<UserModel>()  // إزالة القيم null
          .toList();
          
    } catch (e) {
      print('❌ خطأ في جلب المستخدمين: $e');
      return [];
    }
  }

  // دالة لجلب مستخدم واحد
  Future<UserModel?> getUserById(String id) async {
    try {
      final response = await supabase
          .from('users')
          .select()
          .eq('id', id)
          .single();

      return UserModel.fromJson(response);
    } catch (e) {
      print('❌ خطأ في جلب المستخدم $id: $e');
      return null;
    }
  }
}