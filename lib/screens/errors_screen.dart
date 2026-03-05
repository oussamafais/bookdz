import 'package:flutter/material.dart';

class ErrorsScreen extends StatelessWidget {
  const ErrorsScreen({super.key});
  final Color activeColor = const Color.fromRGBO(246, 55, 63, 1.000);
  final Color inactiveColor = const Color.fromRGBO(160, 160, 204, 1.000);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 30, 42, 1.000),
      body: Center(
          child: Text(
        "حدث خطأ ما",
        style: TextStyle(fontSize: 20, color: Colors.white),
      )),
    );
  }
}
