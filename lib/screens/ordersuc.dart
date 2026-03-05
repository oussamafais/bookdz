import 'package:bookdz/screens/home_screen.dart';
import 'package:flutter/material.dart';

class Ordersuc extends StatelessWidget {
  const Ordersuc({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 30, 42, 1.000),
      body: Container(
        alignment: Alignment.center,
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("images/s.png",scale: 3,),
            SizedBox(height: 20,),
            Container(
              width: double.infinity,
              alignment: Alignment.center,
              child: Text(
                'تم إنشاء طلبك بنجاح يمكنك الأن متابعة حالته في صفحة الطلبات',
                style: TextStyle(color: Colors.white, fontSize: 20),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 20,),
            ElevatedButton(
              onPressed: () {
                // لاحقًا: تحقق من Firebase Auth
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                fixedSize: Size(MediaQuery.of(context).size.width * 0.7, 50),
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
              child: Text("إضغط هنا للعودة"),
            ),
          ],
        ),
      ),
    );
  }
}
