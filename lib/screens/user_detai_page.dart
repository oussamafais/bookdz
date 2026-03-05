import 'package:bookdz/modules/user_model.dart';
import 'package:flutter/material.dart';

// صفحة تفاصيل المستخدم
class UserDetailsPage extends StatelessWidget {
  final UserModel user;

  const UserDetailsPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = const Color(0xFF4361EE);
    final Color accentColor = const Color(0xFF06D6A0);
    final Color warningColor = const Color(0xFFFFB703);
    final Color textColor = const Color(0xFF2B2D42);
    final Color secondaryText = const Color(0xFF8D99AE);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FA),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios_new, color: textColor),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            'ملف المستخدم',
            style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              // بطاقة المعلومات الشخصية
              Container(
                width: double.infinity,
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      // ignore: deprecated_member_use
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // الصورة الشخصية
                    Stack(
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: user.role == 'admin'
                                  ? primaryColor
                                  : accentColor,
                              width: 3,
                            ),
                          ),
                          child: ClipOval(
                            child: _buildAvatar(user.avatar_url),
                          ),
                        ),
                        if (user.role == 'admin')
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: primaryColor,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                              child: const Icon(
                                Icons.admin_panel_settings,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                          ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // الاسم
                    Text(
                      user.ename ?? 'بدون اسم',
                      style: TextStyle(
                        color: textColor,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    // البريد الإلكتروني
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.email_outlined,
                            color: secondaryText, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          user.email ?? 'لا يوجد بريد',
                          style: TextStyle(color: secondaryText),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // شارة الدور
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: user.role == 'admin'
                            // ignore: deprecated_member_use
                            ? primaryColor.withOpacity(0.1)
                            // ignore: deprecated_member_use
                            : accentColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Text(
                        user.role == 'admin' ? 'مسؤول' : 'مستخدم عادي',
                        style: TextStyle(
                          color:
                              user.role == 'admin' ? primaryColor : accentColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // بطاقة الإحصائيات
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    // النقاط
                    Expanded(
                      child: _buildInfoCard(
                        title: 'النقاط',
                        value: '${user.coins ?? 0}',
                        icon: Icons.monetization_on,
                        color: warningColor,
                      ),
                    ),
                    const SizedBox(width: 12),

                    // رقم الهاتف (إذا كان متوفراً)
                    Expanded(
                      child: _buildInfoCard(
                        title: 'الهاتف',
                        value: user.ename ?? 'غير متوفر',
                        icon: Icons.phone,
                        color: accentColor,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // بطاقة معلومات إضافية
              Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // عنوان القسم
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            // ignore: deprecated_member_use
                            color: primaryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(Icons.info_outline,
                              color: primaryColor, size: 20),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'معلومات إضافية',
                          style: TextStyle(
                            color: textColor,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // تاريخ التسجيل
                    _buildInfoRow(
                      icon: Icons.calendar_today,
                      label: 'تاريخ التسجيل',
                      value:
                          user.ename ?? 'غير متوفر', // تأكد من وجود هذا الحقل
                    ),

                    const Divider(height: 24),

                    // آخر نشاط
                    _buildInfoRow(
                      icon: Icons.access_time,
                      label: 'آخر نشاط',
                      value: 'منذ 5 دقائق', // يمكنك إضافة حقل آخر نشاط
                    ),

                    const Divider(height: 24),

                    // حالة الحساب
                    _buildInfoRow(
                      icon: Icons.verified_user,
                      label: 'حالة الحساب',
                      value: 'نشط',
                      valueColor: Colors.green,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // أزرار الإجراءات
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    // زر تعديل
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          // منطق تعديل المستخدم
                        },
                        icon: const Icon(Icons.edit),
                        label: const Text(
                          'تعديل',
                          style: TextStyle(color: Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),

                    // زر حذف
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          _showDeleteConfirmation(context);
                        },
                        icon: const Icon(Icons.delete),
                        label: const Text(
                          'حذف',
                          style: TextStyle(color: Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  // دالة بناء الصورة الشخصية
  Widget _buildAvatar(String? avatarUrl) {
    if (avatarUrl != null && avatarUrl.isNotEmpty) {
      return Image.network(
        avatarUrl,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Colors.grey[300],
            child: const Icon(Icons.person, size: 40),
          );
        },
      );
    }
    return Container(
      color: Colors.grey[300],
      child: const Icon(Icons.person, size: 40),
    );
  }

  // بطاقة معلومات صغيرة
  Widget _buildInfoCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            title,
            style: TextStyle(
              color: const Color(0xFF8D99AE),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  // صف معلومات
  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
    Color valueColor = const Color(0xFF2B2D42),
  }) {
    return Row(
      children: [
        Icon(icon, size: 20, color: const Color(0xFF8D99AE)),
        const SizedBox(width: 12),
        Text(
          '$label:',
          style: const TextStyle(
            color: Color(0xFF8D99AE),
            fontSize: 14,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            color: valueColor,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }



  // نافذة تأكيد الحذف
  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('تأكيد الحذف'),
          content: Text('هل أنت متأكد من حذف المستخدم ${user.ename}؟'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () {
                // منطق الحذف
                Navigator.pop(context);
                Navigator.pop(context); // العودة للقائمة
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('تم حذف ${user.ename}')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              child: const Text(
                'حذف',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }
}
