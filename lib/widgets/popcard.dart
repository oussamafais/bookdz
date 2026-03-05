import 'package:flutter/material.dart';




class Popcard extends StatefulWidget {

  

  @override
  State<Popcard> createState() => _PopcardState();
}

class _PopcardState extends State<Popcard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.4,
      //height: 314,
      clipBehavior: Clip.hardEdge, // ⭐ مهم
      decoration: BoxDecoration(
        color: const Color.fromRGBO(38, 37, 48, 1.000),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Image.asset(
            "images/book.jpg",
            width: double.infinity,
            height: 170,
            fit: BoxFit.cover,
          ),
          SizedBox(
            height: 0,
          ),
          Container(
            padding: EdgeInsets.all(5),
            alignment: Alignment.centerRight,
            child: Text(
              "الأب الغني والأب ",
              textAlign: TextAlign.right,
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Container(
            padding: EdgeInsets.all(5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.add,
                      size: 35,
                      color: Colors.green,
                    )),
                Text(
                  "1200 دج",
                  style: TextStyle(
                      color: const Color.fromRGBO(160, 160, 204, 1.000),
                      fontSize: 15),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}