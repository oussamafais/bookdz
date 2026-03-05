import 'package:flutter/material.dart';

class Textfi extends StatelessWidget {
  const Textfi({super.key, required this.titletextfi});
  final String titletextfi;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          alignment: Alignment.centerRight,
          margin: EdgeInsets.fromLTRB(0, 7, 0, 7),
          child: Text(
            titletextfi,
            textAlign: TextAlign.right,
            style: TextStyle(color: Colors.white, fontSize: 17),
          ),
        ),
      ],
    );
  }
}
