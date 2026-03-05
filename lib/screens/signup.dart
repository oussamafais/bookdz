import 'package:bookdz/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:email_validator/email_validator.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final fullNameController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool isvisibility = true;

  Future<void> signupAndInsert() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      /// تسجيل المستخدم
      final authResponse = await Supabase.instance.client.auth.signUp(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      final user = authResponse.user;

      if (user == null) {
        _showMessage("فشل إنشاء الحساب");
        return;
      }

      /// إدخال البيانات داخل جدول users
      await Supabase.instance.client.from('users').insert({
        "id": user.id,
        "ename": fullNameController.text.trim(),
        "email": user.email,
        "coins": 100,
      });

      _showMessage("تم إنشاء الحساب بنجاح");

      /// الانتقال لصفحة تسجيل الدخول
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => LoginScreen()),
      );
    } catch (e) {
      _showMessage("خطأ: $e");
    }
  }

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    fullNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 30, 42, 1),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 70, 16, 16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "تسجيل حساب جديد",
                    style: TextStyle(color: Colors.white, fontSize: 25),
                  ),
                ),
                const SizedBox(height: 30),

                /// الاسم الكامل
                _buildLabel("الإسم الكامل"),
                _buildTextField(
                  controller: fullNameController,
                  hint: "الإسم الكامل",
                  icon: Icons.person,
                  validator: (v) =>
                      v!.isEmpty ? "أدخل الإسم الكامل" : null,
                ),

                const SizedBox(height: 15),

                /// البريد الإلكتروني
                _buildLabel("البريد الإلكتروني"),
                _buildTextField(
                  controller: emailController,
                  hint: "book@gmail.com",
                  icon: Icons.email,
                  validator: (v) => !EmailValidator.validate(v!)
                      ? "بريد غير صالح"
                      : null,
                ),

                const SizedBox(height: 15),

                /// كلمة المرور
                _buildLabel("كلمة السر"),
                TextFormField(
                  controller: passwordController,
                  obscureText: isvisibility,
                  validator: (v) =>
                      v!.length < 8 ? "كلمة السر ضعيفة" : null,
                  textAlign: TextAlign.right,
                  style: const TextStyle(color: Colors.white),
                  decoration: _inputDecoration(
                    "password",
                    IconButton(
                      icon: Icon(
                        isvisibility
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: Colors.white,
                      ),
                      onPressed: () {
                        setState(() => isvisibility = !isvisibility);
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                /// زر التسجيل
                ElevatedButton(
                  onPressed: signupAndInsert,
                  style: _buttonStyle(),
                  child: const Text("تسجيل حساب جديد"),
                ),

                const SizedBox(height: 10),

                /// زر تسجيل الدخول
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (_) => LoginScreen()),
                    );
                  },
                  style: _buttonStyle(
                    bg: const Color.fromRGBO(30, 30, 42, 1),
                  ),
                  child: const Text("تسجيل الدخول"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// عناصر تصميم

  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerRight,
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 17),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    required String? Function(String?) validator,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      textAlign: TextAlign.right,
      style: const TextStyle(color: Colors.white),
      decoration: _inputDecoration(
        hint,
        Icon(icon, color: Colors.white),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint, Widget icon) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.grey),
      filled: true,
      fillColor: const Color.fromRGBO(56, 54, 73, 1),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      suffixIcon: icon,
    );
  }

  ButtonStyle _buttonStyle({Color bg = const Color.fromRGBO(246, 55, 63, 1)}) {
    return ElevatedButton.styleFrom(
      fixedSize: Size(MediaQuery.of(context).size.width * 0.9, 60),
      backgroundColor: bg,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}
