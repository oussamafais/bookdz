import 'package:bookdz/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ProfilePage extends StatefulWidget {
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final Color activeColor = const Color.fromRGBO(246, 55, 63, 1.000);
  final Color inactiveColor = const Color.fromRGBO(160, 160, 204, 1.000);
  final Color bg = const Color.fromRGBO(30, 30, 42, 1.000);
  final Color w = const Color.fromARGB(255, 255, 255, 255);

  File? _imageFile;
  bool _isUploading = false;
  String? _avatarUrl;
  Map<String, dynamic>? _userData;
  final supabase = Supabase.instance.client;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
  try {
    final user = supabase.auth.currentUser;
    if (user == null) {
      // إذا لم يكن هناك مستخدم مسجل، ارجع لصفحة تسجيل الدخول
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => LoginScreen()),
        );
      }
      return;
    }

    // ✅ جلب بيانات المستخدم من Supabase مباشرة
    final response = await supabase
        .from('users')
        .select('ename, email, coins, avatar_url')
        .eq('id', user.id)
        .maybeSingle();

    if (response != null) {
      setState(() {
        _userData = response;
        _avatarUrl = response['avatar_url'];
      });
      print('✅ تم تحميل بيانات المستخدم: $_userData');
    } else {
      print('⚠️ لا توجد بيانات للمستخدم');
    }
  } catch (e) {
    print('❌ خطأ في تحميل البيانات: $e');
  }
}

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
    }
  }

  // دالة جديدة لبناء الرابط الصحيح

  Future<void> _uploadImage() async {
    if (_imageFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء اختيار صورة أولاً')),
      );
      return;
    }

    setState(() => _isUploading = true);

    try {
      final user = supabase.auth.currentUser;
      if (user == null) throw Exception('المستخدم غير مسجل الدخول');

      final userId = user.id;
      final fileExt = _imageFile!.path.split('.').last;
      final fileName = '${DateTime.now().millisecondsSinceEpoch}.$fileExt';
      final filePath = '$userId/$fileName';

      print('📤 جاري رفع الصورة إلى: $filePath');

      // رفع الصورة
      await supabase.storage.from('avatars').upload(filePath, _imageFile!);

      // الحصول على الرابط العام (الطريقة الصحيحة)
      final imageUrl = supabase.storage.from('avatars').getPublicUrl(filePath);

      print('✅ تم الرفع. الرابط: $imageUrl');

      // تحديث قاعدة البيانات
      await supabase
          .from('users')
          .update({'avatar_url': imageUrl}).eq('id', user.id);

      // تحديث الواجهة
      setState(() {
        _avatarUrl = imageUrl;
        if (_userData != null) {
          _userData!['avatar_url'] = imageUrl;
        }
        _imageFile = null;
        _isUploading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✅ تم رفع الصورة بنجاح'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      print('❌ خطأ في الرفع: $e');
      setState(() => _isUploading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('❌ خطأ: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _showImageSourceDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: bg,
        title: const Text(
          'اختر مصدر الصورة',
          style: TextStyle(color: Colors.white),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library, color: Colors.white),
              title:
                  const Text('المعرض', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.gallery);
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt, color: Colors.white),
              title:
                  const Text('الكاميرا', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.camera);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        centerTitle: true,
        title: Text("الملف الشخصي", style: TextStyle(color: w)),
      ),
      body: RefreshIndicator(
        onRefresh: _loadUserData,
        child: _userData == null
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Center(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 10),

                      // صورة البروفيل
                      GestureDetector(
                        onTap: _showImageSourceDialog,
                        child: Stack(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: activeColor,
                                borderRadius: BorderRadius.circular(100),
                                boxShadow: [
                                  BoxShadow(
                                    // ignore: deprecated_member_use
                                    color: activeColor.withOpacity(0.3),
                                    blurRadius: 10,
                                    spreadRadius: 5,
                                  ),
                                ],
                              ),
                              width: 150,
                              height: 150,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(100),
                                child: _buildAvatarImage(),
                              ),
                            ),
                            if (_isUploading)
                              Positioned.fill(
                                child: Container(
                                  decoration: BoxDecoration(
                                    // ignore: deprecated_member_use
                                    color: Colors.black.withOpacity(0.5),
                                    borderRadius: BorderRadius.circular(100),
                                  ),
                                  child: const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                ),
                              ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                padding: const EdgeInsets.all(5),
                                decoration: const BoxDecoration(
                                  color: Colors.blue,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.camera_alt,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        ' ${_userData!['ename']}',
                        style:
                            const TextStyle(color: Colors.white, fontSize: 25),
                      ),

                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15, vertical: 8),
                        decoration: BoxDecoration(
                          // ignore: deprecated_member_use
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.email_outlined,
                                color: Colors.white, size: 18),
                            const SizedBox(width: 10),
                            Text(
                              '${_userData!['email']}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 10),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildInfoItem(
                              Icons.wallet, '${_userData!['coins']}', 'الرصيد'),
                          _buildInfoItem(Icons.people, '1.2k', 'متابع'),
                          _buildInfoItem(Icons.favorite, '340', 'إعجاب'),
                        ],
                      ),

                      const SizedBox(height: 20),

                      if (_imageFile != null)
                        ElevatedButton(
                          onPressed: _isUploading ? null : _uploadImage,
                          style: ElevatedButton.styleFrom(
                            fixedSize: Size(
                                MediaQuery.of(context).size.width * 0.9, 70),
                            backgroundColor: activeColor,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            side: BorderSide.none,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: _isUploading
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Text("تأكيد رفع الصورة"),
                        ),

                      const SizedBox(height: 10),

                      ElevatedButton(
                        onPressed: _showImageSourceDialog,
                        style: ElevatedButton.styleFrom(
                          fixedSize:
                              Size(MediaQuery.of(context).size.width * 0.9, 70),
                          backgroundColor: inactiveColor,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          side: BorderSide.none,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text("تغيير صورة البروفايل"),
                      ),

                      const SizedBox(height: 10),

                      // زر عرض الرابط الحالي
                      ElevatedButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              backgroundColor: bg,
                              title: const Text('الرابط الحالي',
                                  style: TextStyle(color: Colors.white)),
                              content: Text(
                                _avatarUrl ?? 'لا يوجد رابط',
                                style: const TextStyle(color: Colors.white),
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('حسناً',
                                      style: TextStyle(color: Colors.blue)),
                                ),
                              ],
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          fixedSize:
                              Size(MediaQuery.of(context).size.width * 0.9, 70),
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          side: BorderSide.none,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text("عرض الرابط الحالي"),
                      ),

                      const SizedBox(height: 10),

                      ElevatedButton(
                        onPressed: () async {
                          await supabase.auth.signOut();

                          if (!context.mounted) return;

                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => LoginScreen()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          fixedSize:
                              Size(MediaQuery.of(context).size.width * 0.9, 70),
                          backgroundColor: activeColor,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          side: BorderSide.none,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text("تسجيل الخروج"),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildAvatarImage() {
    if (_imageFile != null) {
      return Image.file(
        _imageFile!,
        fit: BoxFit.cover,
        width: 150,
        height: 150,
      );
    }

    // بناء الرابط الصحيح
    final correctUrl = _avatarUrl;

    if (correctUrl != null) {
      print('🖼️ محاولة تحميل: $correctUrl');

      return Image.network(
        correctUrl,
        fit: BoxFit.cover,
        width: 150,
        height: 150,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            color: Colors.grey[800],
            child: Center(
              child: CircularProgressIndicator(
                value: loadingProgress.expectedTotalBytes != null
                    ? loadingProgress.cumulativeBytesLoaded /
                        loadingProgress.expectedTotalBytes!
                    : null,
                color: Colors.white,
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          print('❌ فشل تحميل الصورة: $correctUrl');
          print('❌ الخطأ: $error');
          return Container(
            color: Colors.grey[800],
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.broken_image,
                  size: 50,
                  color: Colors.white70,
                ),
                const SizedBox(height: 5),
                Text(
                  'فشل التحميل',
                  style: TextStyle(
                    // ignore: deprecated_member_use
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 12,
                  ),
                ),
                Text(
                  correctUrl.length > 30
                      ? '${correctUrl.substring(0, 30)}...'
                      : correctUrl,
                  style: TextStyle(
                    // ignore: deprecated_member_use
                    color: Colors.white.withOpacity(0.5),
                    fontSize: 8,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        },
      );
    }

    return const Icon(
      Icons.person,
      size: 80,
      color: Colors.white,
    );
  }

  Widget _buildInfoItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 22),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            // ignore: deprecated_member_use
            color: Colors.white.withOpacity(0.8),
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
