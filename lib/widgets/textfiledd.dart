import 'package:flutter/material.dart';

class Textfiledd extends StatelessWidget {
  const Textfiledd({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: null,
      style: TextStyle(
        color: const Color.fromRGBO(160, 160, 204, 1.000),
      ),
      textAlign: TextAlign.right,
      decoration: InputDecoration(
        hintText: "hintText",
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
              color: const Color.fromRGBO(56, 54, 73, 1.000), width: 2),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
