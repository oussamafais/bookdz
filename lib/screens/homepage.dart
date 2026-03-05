import 'package:bookdz/modules/product_model.dart';
import 'package:bookdz/modules/product_service.dart';
import 'package:bookdz/provider/cart.dart';
import 'package:bookdz/screens/book_details_page.dart';
import 'package:bookdz/widgets/mydrawer.dart';
import 'package:bookdz/widgets/showdialogsearch.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart'; // أضف هذا

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Color activeColor = const Color.fromRGBO(246, 55, 63, 1.000);
  final Color inactiveColor = const Color.fromRGBO(160, 160, 204, 1.000);
  final supabase = Supabase.instance.client;
final productService = ProductService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 30, 42, 1.000),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(30, 30, 42, 1.000),
        toolbarHeight: 70,
        centerTitle: true,
        title: Consumer<Cart>(builder: ((context, classInstancee, child) {
          return Text(
            "${classInstancee.myName}",
            style: TextStyle(color: Colors.white),
          );
        })),
        leading: Padding(
          padding: const EdgeInsets.only(left: 15),
          child: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications),
            iconSize: 35,
            color: inactiveColor,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Text(
              "1000 Coins",
              style: TextStyle(color: inactiveColor, fontSize: 16),
            ),
          ),
        ],
      ),
      drawer: MyDrawer(),
      body: StreamBuilder<List<Product>>(
        stream: supabase
            .from('products')
            .stream(primaryKey: ['id'])
            .map((data) => data.map((json) => Product.fromJson(json)).toList()),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting && !snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("خطأ: ${snapshot.error}"));
          }

          final products = snapshot.data ?? [];

          return SingleChildScrollView(
            child: Center(
              child: Container(
                width: MediaQuery.of(context).size.width * 0.90,
                child: Column(children: [
                  Container(
                    margin: EdgeInsets.only(top: 20),
                    child: Text(
                      "ما الكتاب الذي تود طلبه عبر تطبيقنا؟",
                      style: TextStyle(color: Colors.white, fontSize: 27),
                      textAlign: TextAlign.right,
                    ),
                  ),
                  SizedBox(
                    height: 25,
                  ),
                  Container(
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            ShowDialogSearch.show(context);
                          },
                          icon: Icon(Icons.tune),
                          style: IconButton.styleFrom(
                            backgroundColor:
                                const Color.fromRGBO(246, 55, 63, 1.000),
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.all(12),
                            iconSize: 35,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 7,
                        ),
                        Expanded(
                          child: TextField(
                            style: TextStyle(
                              color: const Color.fromRGBO(160, 160, 204, 1.000),
                            ),
                            textAlign: TextAlign.right,
                            decoration: InputDecoration(
                              hintText: "إبحث عن كتاب",
                              suffixIcon: Icon(
                                Icons.search,
                                color: const Color.fromRGBO(
                                    160, 160, 204, 1.000),
                                size: 42,
                              ),
                              hintStyle: TextStyle(
                                color: const Color.fromRGBO(
                                    160, 160, 204, 1.000),
                              ),
                              filled: true,
                              fillColor:
                                  const Color.fromRGBO(56, 54, 73, 1.000),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: const Color.fromRGBO(
                                        56, 54, 73, 1.000),
                                    width: 2),
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Container(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "عرض الكل",
                          style: TextStyle(
                              color: const Color.fromRGBO(160, 160, 204, 1.000),
                              fontSize: 14),
                          textAlign: TextAlign.right,
                        ),
                        Text(
                          "الكتب الأكثر طلبا",
                          style: TextStyle(color: Colors.white, fontSize: 16),
                          textAlign: TextAlign.right,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  //product
                  products.isEmpty
                      ? Container(
                          height: 200,
                          child: Center(
                            child: Text(
                              "لا توجد كتب متاحة",
                              style: TextStyle(color: inactiveColor),
                            ),
                          ),
                        )
                      : GridView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 1,
                              mainAxisSpacing: 10,
                              childAspectRatio: 0.75),
                          itemCount: products.length,
                          itemBuilder: (BuildContext context, int index) {
                            final product = products[index];
                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  PageRouteBuilder(
                                    pageBuilder: (context, animation,
                                            secondaryAnimation) =>
                                        BookDetailsPage(productId: product.id),
                                    transitionDuration: Duration(milliseconds: 0),
                                  ),
                                );
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: product.imageUrl != null &&
                                            product.imageUrl!.isNotEmpty
                                        ? NetworkImage(product.imageUrl!)
                                        : const AssetImage(
                                            'assets/images/default_book.jpg'),
                                    fit: BoxFit.cover,
                                    onError: (exception, stackTrace) {
                                      print('❌ فشل تحميل الصورة: $exception');
                                    },
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                margin: EdgeInsets.symmetric(horizontal: 5),
                                child: Stack(
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        gradient: LinearGradient(
                                          begin: Alignment.bottomCenter,
                                          end: Alignment.center,
                                          colors: [
                                            Colors.black.withOpacity(1),
                                            Colors.transparent,
                                          ],
                                        ),
                                      ),
                                    ),
                                    Align(
                                      alignment: Alignment.bottomRight,
                                      child: Padding(
                                        padding: EdgeInsets.all(20),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Text(
                                              product.title,
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 15,
                                              ),
                                              textAlign: TextAlign.end,
                                            ),
                                            Text(
                                              product.isFree
                                                  ? "مجاني"
                                                  : "${product.price} دج",
                                              style: TextStyle(
                                                  color: product.isFree
                                                      ? Colors.green
                                                      : inactiveColor,
                                                  fontSize: 17),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ]),
              ),
            ),
          );
        },
      ),
    );
  }
}