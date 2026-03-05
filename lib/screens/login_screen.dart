import 'package:bookdz/screens/signup.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:bookdz/screens/auth_gate.dart';


class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailcontroller = TextEditingController();

  final passcontroller = TextEditingController();
  final colortext = Color.fromRGBO(160, 160, 204, 1.000);

  signIn() async {
    try {
      final response = await Supabase.instance.client.auth.signInWithPassword(
        email: emailcontroller.text,
        password: passcontroller.text,
      );

      if (response.user != null) {
        print("التسجيل ناجح: ${response.user!.email}");

        // ✅ صح: استخدم AuthGate للتحقق من الصلاحية
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const AuthGate()),
        );
      } else {
        print("خطأ في تسجيل الدخول: ${response.error?.message}");
      }
    } catch (e) {
      print("خطأ: $e");
    }
  }

  void dispose() {
    emailcontroller.dispose();
    passcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 30, 42, 1.000),
      body: SingleChildScrollView(
        child: Padding(
          //padding: const EdgeInsets.all(16.0),
          padding: EdgeInsets.fromLTRB(16, 70, 16, 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                alignment: Alignment.centerRight,
                child: Text(
                  "تسجيل الدخول",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                  ),
                  textAlign: TextAlign.right,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                alignment: Alignment.centerRight,
                child: Text(
                  "يُرجى ملء البريد الإلكتروني وكلمة المرور لتسجيل الدخول إلى حسابك",
                  style: TextStyle(
                    color: const Color.fromRGBO(160, 160, 204, 1.000),
                  ),
                  textAlign: TextAlign.right,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                padding: EdgeInsets.all(20),
                width: MediaQuery.of(context).size.width * 0.9,
                //height: 200,
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(43, 42, 56, 1.000),
                  borderRadius: BorderRadius.circular(25),
                ),

                child: Column(
                  children: [
                    Container(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "البريد الإلكتروني",
                        textAlign: TextAlign.right,
                        style: TextStyle(color: Colors.white, fontSize: 17),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
                      child: TextField(
                        controller: emailcontroller,
                        style: TextStyle(
                          color: const Color.fromRGBO(160, 160, 204, 1.000),
                        ),
                        textAlign: TextAlign.right,
                        decoration: InputDecoration(
                          hintText: "book@gmail.com",
                          hintStyle: TextStyle(
                            color: const Color.fromRGBO(160, 160, 204, 1.000),
                          ),
                          filled: true,
                          fillColor: const Color.fromRGBO(56, 54, 73, 1.000),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: const Color.fromRGBO(56, 54, 73, 1.000),
                                width: 2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "كلمة السر",
                        textAlign: TextAlign.right,
                        style: TextStyle(color: Colors.white, fontSize: 17),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
                      child: TextField(
                        controller: passcontroller,
                        style: TextStyle(
                          color: const Color.fromRGBO(160, 160, 204, 1.000),
                        ),
                        textAlign: TextAlign.right,
                        decoration: InputDecoration(
                          hintText: "كلمة السر",
                          hintStyle: TextStyle(
                            color: const Color.fromRGBO(160, 160, 204, 1.000),
                          ),
                          filled: true,
                          fillColor: const Color.fromRGBO(56, 54, 73, 1.000),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: const Color.fromRGBO(56, 54, 73, 1.000),
                                width: 2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 7,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => LoginScreen()));
                          },
                          child: Text(
                            "إضغط هنا",
                            style: TextStyle(
                              color: const Color.fromARGB(255, 82, 82, 255),
                            ),
                            textAlign: TextAlign.right,
                          ),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Text(
                          "نسيت كلمة السر؟",
                          style: TextStyle(
                            color: colortext,
                          ),
                          textAlign: TextAlign.right,
                        ),
                      ],
                    ),
                    Text(
                      "أو",
                      style: TextStyle(color: colortext),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Image.asset(
                        "images/google.png",
                        scale: 12,
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 45),
              ElevatedButton(
                onPressed: () {
                  signIn();
                },
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(MediaQuery.of(context).size.width * 0.9, 70),
                  backgroundColor: const Color.fromRGBO(246, 55, 63, 1.000),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  side: BorderSide.none,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  textStyle: TextStyle(
                    fontSize: 17,
                    color: Colors.white,
                    fontFamily: "no",
                  ),
                ),
                child: Text("تسجيل الدخول"),
              ),
              SizedBox(
                height: 10,
              ),
              ElevatedButton(
                onPressed: () {
                  // لاحقًا: تحقق من Firebase Auth
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => Signup()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(MediaQuery.of(context).size.width * 0.9, 70),
                  backgroundColor: const Color.fromRGBO(30, 30, 42, 1.000),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  side: BorderSide.none,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  textStyle: TextStyle(
                    fontSize: 17,
                    color: const Color.fromRGBO(246, 55, 63, 1.000),
                    fontFamily: "no",
                  ),
                ),
                child: Text("تسجيل حساب جديد"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

extension on AuthResponse {
  get error => null;
}
