import 'package:bookdz/screens/home_screen.dart';
import 'package:bookdz/screens/ordersuc.dart';
import 'package:flutter/material.dart';

class Cart extends StatelessWidget {
  const Cart({super.key});
  final Color activeColor = const Color.fromRGBO(246, 55, 63, 1.000);
  final Color inactiveColor = const Color.fromRGBO(160, 160, 204, 1.000);
  final Color wh = const Color.fromARGB(255, 255, 255, 255);

  get coins => null;

  get myName => null;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 30, 42, 1.000),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(30, 30, 42, 1.000),
        toolbarHeight: 70,
        centerTitle: true,
        title: const Text(
          'السلة',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        leading: Padding(
          padding: const EdgeInsets.only(left: 15),
          child: IconButton(
            onPressed: () {
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeScreen()),
                );
            },
            icon: const Icon(Icons.arrow_back),
            color: inactiveColor,
            iconSize: 35,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          alignment: Alignment.center,
          width: MediaQuery.of(context).size.width * 1,
          child: Column(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: MediaQuery.of(context).size.width * 0.96,
                    height: 200,
                    margin: EdgeInsets.all(7),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: const Color.fromRGBO(38, 37, 48, 1.000),
                    ),
                    child: Row(
                      children: [
                        Container(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Container(
                                margin: EdgeInsets.all(5),
                                padding: EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                    color: activeColor,
                                    borderRadius: BorderRadius.circular(10)),
                                child: Text(
                                  "9000 دج",
                                  style: TextStyle(
                                      fontSize: 17,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              Container(
                                  margin: EdgeInsets.all(5),
                                  padding: EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                      color: activeColor,
                                      borderRadius: BorderRadius.circular(10)),
                                  child: IconButton(
                                    onPressed: () {},
                                    icon:
                                        Icon(Icons.remove_shopping_cart_sharp),
                                    color: Colors.white,
                                  )),
                            ],
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.all(5),
                          alignment: Alignment.center,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Text(
                                "أماريتا 2",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 17),
                              ),
                              Text(
                                "عمرو عبد الحميد",
                                style: TextStyle(
                                    color: inactiveColor, fontSize: 13),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                    color: inactiveColor,
                                    borderRadius: BorderRadius.circular(10)),
                                child: Row(
                                  children: [
                                    IconButton(
                                        onPressed: () {},
                                        icon: Icon(Icons.add)),
                                    Text(
                                      "1",
                                      style: TextStyle(
                                          color: activeColor,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15),
                                    ),
                                    IconButton(
                                        onPressed: () {},
                                        icon: Icon(Icons.remove))
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.all(5),
                          //height: 200,
                          width: 145,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage("images/amarita.jpeg"),
                                  fit: BoxFit.cover),
                              borderRadius: BorderRadius.circular(20)),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width * 0.96,
                    height: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: const Color.fromRGBO(38, 37, 48, 1.000),
                    ),
                    child: Row(
                      children: [
                        Container(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Container(
                                margin: EdgeInsets.all(5),
                                padding: EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                    color: activeColor,
                                    borderRadius: BorderRadius.circular(10)),
                                child: Text(
                                  "9000 دج",
                                  style: TextStyle(
                                      fontSize: 17,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              Container(
                                  margin: EdgeInsets.all(5),
                                  padding: EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                      color: activeColor,
                                      borderRadius: BorderRadius.circular(10)),
                                  child: IconButton(
                                    onPressed: () {},
                                    icon:
                                        Icon(Icons.remove_shopping_cart_sharp),
                                    color: Colors.white,
                                  )),
                            ],
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.all(5),
                          alignment: Alignment.center,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Text(
                                "أماريتا 2",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 17),
                              ),
                              Text(
                                "عمرو عبد الحميد",
                                style: TextStyle(
                                    color: inactiveColor, fontSize: 13),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                    color: inactiveColor,
                                    borderRadius: BorderRadius.circular(10)),
                                child: Row(
                                  children: [
                                    IconButton(
                                        onPressed: () {},
                                        icon: Icon(Icons.add)),
                                    Text(
                                      "1",
                                      style: TextStyle(
                                          color: activeColor,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15),
                                    ),
                                    IconButton(
                                        onPressed: () {},
                                        icon: Icon(Icons.remove))
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.all(5),
                          //height: 200,
                          width: 145,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage("images/book.jpg"),
                                  fit: BoxFit.cover),
                              borderRadius: BorderRadius.circular(20)),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width * 0.96,
                    height: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: const Color.fromRGBO(38, 37, 48, 1.000),
                    ),
                    child: Row(
                      children: [
                        Container(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Container(
                                margin: EdgeInsets.all(5),
                                padding: EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                    color: activeColor,
                                    borderRadius: BorderRadius.circular(10)),
                                child: Text(
                                  "9000 دج",
                                  style: TextStyle(
                                      fontSize: 17,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              Container(
                                  margin: EdgeInsets.all(5),
                                  padding: EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                      color: activeColor,
                                      borderRadius: BorderRadius.circular(10)),
                                  child: IconButton(
                                    onPressed: () {},
                                    icon:
                                        Icon(Icons.remove_shopping_cart_sharp),
                                    color: Colors.white,
                                  )),
                            ],
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.all(5),
                          alignment: Alignment.center,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Text(
                                "أماريتا 2",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 17),
                              ),
                              Text(
                                "عمرو عبد الحميد",
                                style: TextStyle(
                                    color: inactiveColor, fontSize: 13),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                    color: inactiveColor,
                                    borderRadius: BorderRadius.circular(10)),
                                child: Row(
                                  children: [
                                    IconButton(
                                        onPressed: () {},
                                        icon: Icon(Icons.add)),
                                    Text(
                                      "1",
                                      style: TextStyle(
                                          color: activeColor,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15),
                                    ),
                                    IconButton(
                                        onPressed: () {},
                                        icon: Icon(Icons.remove))
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.all(5),
                          //height: 200,
                          width: 145,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage("images/book.jpg"),
                                  fit: BoxFit.cover),
                              borderRadius: BorderRadius.circular(20)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 200,
        width: MediaQuery.of(context).size.width * 0.94,
        margin: EdgeInsets.all(10),
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          border: Border.all(color: inactiveColor, width: 1),
          borderRadius: BorderRadius.circular(10),
          color: const Color.fromARGB(255, 48, 48, 56),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(
              height: 115,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "210000 دج",
                        style: TextStyle(color: wh, fontSize: 17),
                      ),
                      Text(
                        "2100 دج",
                        style: TextStyle(color: wh, fontSize: 17),
                      ),
                      Text(
                        "2100 دج",
                        style: TextStyle(color: wh, fontSize: 17),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "السعر",
                        style: TextStyle(color: inactiveColor, fontSize: 17),
                      ),
                      Text(
                        "التوصيل",
                        style: TextStyle(color: inactiveColor, fontSize: 17),
                      ),
                      Text(
                        "السعر الإجمالي",
                        style: TextStyle(color: inactiveColor, fontSize: 17),
                      )
                    ],
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {
                // لاحقًا: تحقق من Firebase Auth
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const Ordersuc()),
                );
              },
              style: ElevatedButton.styleFrom(
                fixedSize: Size(MediaQuery.of(context).size.width * 0.8, 50),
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
              child: Text("إنشاء طلب"),
            ),
          ],
        ),
      ),
    );
  }
}
