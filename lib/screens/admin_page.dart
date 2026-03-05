import 'dart:io';
import 'package:bookdz/modules/users_service.dart';
import 'package:bookdz/screens/login_screen.dart';
import 'package:bookdz/screens/upload_book.dart';
import 'package:bookdz/screens/user_detai_page.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:bookdz/modules/user_model.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AdminMobileScreen extends StatefulWidget {
  const AdminMobileScreen({super.key});

  @override
  State<AdminMobileScreen> createState() => _AdminMobileScreenState();
}

class _AdminMobileScreenState extends State<AdminMobileScreen> {
  // ألوان عصرية للهاتف
  final Color bgColor = const Color(0xFFF5F7FA);
  final Color primaryColor = const Color(0xFF4361EE);
  final Color accentColor = const Color(0xFF06D6A0);
  final Color warningColor = const Color(0xFFFFB703);
  final Color textColor = const Color(0xFF2B2D42);
  final Color secondaryText = const Color(0xFF8D99AE);
  //-------------------------------------------------------
  final UsersService _usersService = UsersService();
  late Future<List<UserModel>> _usersFuture;
  late Future<UserModel?> _currentUserFuture; // ✅ أضف هذا السطر
  File? coverImage;
  File? pdfFile;
  int _currentIndex = 0;
 
  @override
  void initState() {
    super.initState();
    _usersFuture = _usersService.getUsers();
    _currentUserFuture = _getCurrentUser();
  }

  // 📸 اختيار صورة الغلاف
  Future<void> pickCoverImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        coverImage = File(image.path);
      });
    }
  }

// ✅ دالة جديدة لجلب المستخدم الحالي
  Future<UserModel?> _getCurrentUser() async {
    final currentUserId = Supabase.instance.client.auth.currentUser?.id;
    if (currentUserId == null) return null;

    final users = await _usersService.getUsers();

    try {
      // استخدام firstWhere بدون orElse والتعامل مع الاستثناء
      return users.firstWhere((user) => user.id == currentUserId);
    } catch (e) {
      // إذا لم يتم العثور على المستخدم، أرجع null أو أول مستخدم
      return users.isNotEmpty ? users.first : null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: bgColor,
        appBar: _buildAppBar(),
        body: _buildBody(),
        bottomNavigationBar: _buildBottomNavBar(),
      ),
    );
  }

  // ✅ AppBar بسيط للهاتف
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      title: Row(
        children: [
          Container(
            width: 35,
            height: 35,
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.grid_view,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            'لوحة التحكم',
            style: TextStyle(
              color: Color(0xFF2B2D42),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      // في _buildAppBar() أضف زر جديد
      actions: [
        // زر طلبات الدفع
        IconButton(
          icon: Icon(Icons.payment, color: primaryColor),
          onPressed: () {

          },
        ),
        IconButton(
          icon: Icon(Icons.notifications_outlined, color: secondaryText),
          onPressed: () {},
        ),
      ],
    );
  }

  // ✅ المحتوى الرئيسي حسب التبويب
  Widget _buildBody() {
    switch (_currentIndex) {
      case 0:
        return _buildHomeTab();
      case 1:
        return _buildUsersTab();
      case 2:
        return _buildStatsTab();
      case 3:
        return _buildProfileTab();
      default:
        return _buildHomeTab();
    }
  }

  // ✅ التبويب الرئيسي (الصفحة الأولى)
  Widget _buildHomeTab() {
    return FutureBuilder<List<UserModel>>(
      future: _usersFuture,
      builder: (context, snapshot) {
        final users = snapshot.data ?? [];

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // تحية المستخدم
              Text(
                'مرحباً بعودتك! 👋',
                style: TextStyle(
                  color: textColor,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'الأربعاء، 17 فبراير 2026',
                style: TextStyle(color: secondaryText, fontSize: 14),
              ),

              const SizedBox(height: 24),

              // بطاقات الإحصائيات - تمرير أفقي
              SizedBox(
                height: 120,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildStatCard(
                      title: 'المستخدمين',
                      value: users.length.toString(),
                      icon: Icons.people,
                      color: primaryColor,
                    ),
                    _buildStatCard(
                      title: 'المسؤولين',
                      value: users
                          .where((u) => u.role == 'admin')
                          .length
                          .toString(),
                      icon: Icons.admin_panel_settings,
                      color: accentColor,
                    ),
                    _buildStatCard(
                      title: 'النقاط',
                      value: users
                          .fold(0, (sum, u) => sum + (u.coins ?? 0))
                          .toString(),
                      icon: Icons.monetization_on,
                      color: warningColor,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // قسم سريع
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'أحدث المستخدمين',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      setState(() => _currentIndex = 1);
                    },
                    child: const Text('عرض الكل'),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // قائمة أحدث المستخدمين
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: users.length > 3 ? 3 : users.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final user = users[index];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: user.role == 'admin'
                            // ignore: deprecated_member_use
                            ? primaryColor.withOpacity(0.1)
                            // ignore: deprecated_member_use
                            : accentColor.withOpacity(0.1),
                        child: Text(
                          user.ename?[0] ?? 'U',
                          style: TextStyle(
                            color: user.role == 'admin'
                                ? primaryColor
                                : accentColor,
                          ),
                        ),
                      ),
                      title: Text(user.ename ?? 'مستخدم'),
                      subtitle: Text(user.email ?? ''),
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          // ignore: deprecated_member_use
                          color: Colors.amber.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${user.coins ?? 0} نقطة',
                          style: const TextStyle(
                            color: Colors.amber,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 24),

              // زر سريع للإجراءات
              GestureDetector(
                onTap: () {
                  _showAddBookDialog(); // استدعاء دالة جديدة
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add, color: Colors.white),
                      SizedBox(width: 8),
                      Text(
                        'إضافة كتاب جديد',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ✅ بطاقة إحصائية للتمرير الأفقي
  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(left: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(1),
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              color: textColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            title,
            style: TextStyle(color: secondaryText, fontSize: 12),
          ),
        ],
      ),
    );
  }

  
    final TextEditingController _search = TextEditingController();
    List<UserModel> _allUsers = [];
    List<UserModel> _filteredUsers = [];
void _searchUsers(String text){
    final query = text.toLowerCase();
    setState(() {
      _filteredUsers = _allUsers.where((user){
        final name = (user.ename ?? '').toLowerCase();
        return name.contains(query);

      }).toList();
    });
  }
  // ✅ تبويب المستخدمين
  Widget _buildUsersTab() {


    return FutureBuilder<List<UserModel>>(
      future: _usersFuture,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        if (_allUsers.isEmpty) {
          _allUsers = snapshot.data!;
          _filteredUsers = _allUsers;
        }

        return Column(
          children: [
            // شريط البحث
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                controller: _search,
                onChanged: _searchUsers,
                decoration: InputDecoration(
                  hintText: 'بحث عن مستخدم...',
                  border: InputBorder.none,
                  icon: Icon(Icons.search),
                ),
              ),
            ),

            // قائمة المستخدمين
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _filteredUsers.length,
                itemBuilder: (context, index) {
                  final user = _filteredUsers[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => UserDetailsPage(user: user),
                        ),
                      );
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: user.role == 'admin'
                                // ignore: deprecated_member_use
                                ? primaryColor.withOpacity(0.1)
                                // ignore: deprecated_member_use
                                : accentColor.withOpacity(0.1),
                            child: Text(
                              user.ename?[0] ?? 'U',
                              style: TextStyle(
                                color: user.role == 'admin'
                                    ? primaryColor
                                    : accentColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  user.ename ?? 'بدون اسم',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  user.email ?? '',
                                  style: TextStyle(
                                    color: secondaryText,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: user.role == 'admin'
                                  // ignore: deprecated_member_use
                                  ? primaryColor.withOpacity(0.1)
                                  // ignore: deprecated_member_use
                                  : accentColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              user.role == 'admin' ? 'مسؤول' : 'مستخدم',
                              style: TextStyle(
                                color: user.role == 'admin'
                                    ? primaryColor
                                    : accentColor,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  // ✅ تبويب الإحصائيات (بسيط)
  Widget _buildStatsTab() {
    return FutureBuilder<List<UserModel>>(
      future: _usersFuture,
      builder: (context, snapshot) {
        final users = snapshot.data ?? [];

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // بطاقة إحصائية كبيرة
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'إجمالي المستخدمين',
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      users.length.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // بطاقتان في صف
              Row(
                children: [
                  Expanded(
                    child: _buildSimpleStatCard(
                      title: 'المسؤولين',
                      value: users
                          .where((u) => u.role == 'admin')
                          .length
                          .toString(),
                      icon: Icons.admin_panel_settings,
                      color: accentColor,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildSimpleStatCard(
                      title: 'المستخدمين',
                      value: users
                          .where((u) => u.role != 'admin')
                          .length
                          .toString(),
                      icon: Icons.people,
                      color: warningColor,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // بطاقة النقاط
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            // ignore: deprecated_member_use
                            color: Colors.amber.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.monetization_on,
                              color: Colors.amber),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'إجمالي النقاط',
                          style: TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      users
                          .fold(0, (sum, u) => sum + (u.coins ?? 0))
                          .toString(),
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // بطاقة إحصائية بسيطة
  Widget _buildSimpleStatCard({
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
            style: TextStyle(
              color: textColor,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            title,
            style: TextStyle(color: secondaryText, fontSize: 12),
          ),
        ],
      ),
    );
  }

// صورة الملف الشخصي
  Widget _buildAvatar(String? avatarUrl) {
    if (avatarUrl != null && avatarUrl.isNotEmpty) {
      return CachedNetworkImage(
        imageUrl: avatarUrl,
        fit: BoxFit.cover,
        placeholder: (context, url) => Container(
          color: Colors.grey[300],
          child: const Center(
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
        errorWidget: (context, url, error) {
          print('❌ خطأ في تحميل الصورة: $error');
          return Container(
            alignment: Alignment.center,
            width: 100,
            height: double.infinity,
            color: Colors.grey[300],
            child: const Icon(Icons.person, size: 60),
          );
        },
      );
    }

    return Container(
      width: 100,
      height: double.infinity,
      color: Colors.grey[300],
      child: const Icon(Icons.person, size: 60),
    );
  }

// ✅ تبويب الملف الشخصي - النسخة المصححة
  Widget _buildProfileTab() {
    return FutureBuilder<UserModel?>(
        // ✅ استخدم UserModel? وليس List
        future: _currentUserFuture, // ✅ استخدم future الخاص بالمستخدم الحالي
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final currentUser = snapshot.data; // ✅ هذا هو المستخدم الحالي الحقيقي

          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // صورة المستخدم
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    // ignore: deprecated_member_use
                    color: primaryColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: ClipOval(
                    // ✅ استخدم ClipOval للصورة الدائرية
                    child: _buildAvatar(currentUser?.avatar_url),
                  ),
                ),

                const SizedBox(height: 16),

                // اسم المستخدم - ✅ مصحح
                Text(
                  currentUser?.ename != null
                      ? 'المسؤول: ${currentUser!.ename}'
                      : 'المسؤول',
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                // البريد الإلكتروني
                Text(
                  currentUser?.email ?? 'admin@example.com',
                  style: TextStyle(color: secondaryText),
                ),

                const SizedBox(height: 24),

                // زر تسجيل الخروج
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 32),
                  child: ElevatedButton(
                    onPressed: () async {
                      await Supabase.instance.client.auth.signOut();
                      if (mounted) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => LoginScreen()),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('تسجيل الخروج'),
                  ),
                ),
              ],
            ),
          );
        });
  }

  // ✅ Bottom Navigation Bar للهاتف
  Widget _buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        backgroundColor: Colors.white,
        selectedItemColor: primaryColor,
        unselectedItemColor: secondaryText,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'الرئيسية',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people_outline),
            activeIcon: Icon(Icons.people),
            label: 'المستخدمين',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart_outlined),
            activeIcon: Icon(Icons.bar_chart),
            label: 'الإحصائيات',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'الملف',
          ),
        ],
      ),
    );
  }

// ✅ دالة عرض نموذج إضافة كتاب في Bottom Sheet
  void _showAddBookDialog() {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Dialog(
            // <--- 👈 هذا السطر هو الذي يجعلها في المنتصف
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            elevation: 8,
            insetPadding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Container(
              width: 400,
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.8,
              ),
              child: _buildAddBook(),
            ),
          ),
        ); // <--- 👈 هنا ينتهي الـ Dialog
      },
    );
  }

  Widget _buildAddBook() {
    return AddBookPage();
  }
}
