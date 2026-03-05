import 'package:bookdz/modules/product_model.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class BookDetailsPage extends StatefulWidget {
  final String productId; // تغيير من Product إلى String

  const BookDetailsPage({super.key, required this.productId});

  @override
  State<BookDetailsPage> createState() => _BookDetailsPageState();
}

class _BookDetailsPageState extends State<BookDetailsPage> {
  final Color activeColor = const Color.fromRGBO(246, 55, 63, 1.000);
  final Color inactiveColor = const Color.fromRGBO(160, 160, 204, 1.000);
  final Color backgroundColor = const Color.fromRGBO(30, 30, 42, 1.000);
  final Color cardColor = const Color.fromRGBO(56, 54, 73, 1.000);
  
  final supabase = Supabase.instance.client;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.favorite_border, color: activeColor, size: 28),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.share, color: inactiveColor, size: 28),
          ),
          SizedBox(width: 10),
        ],
      ),
      body: StreamBuilder<Product>(
        stream: supabase
            .from('products')
            .stream(primaryKey: ['id'])
            .eq('id', widget.productId)
            .map((data) => Product.fromJson(data.first)),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError || !snapshot.hasData) {
            return Center(
              child: Text(
                'حدث خطأ في تحميل البيانات',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          final product = snapshot.data!;

          return SingleChildScrollView(
            child: Column(
              children: [
                // صورة الكتاب
                Container(
                  height: 450,
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 15,
                        offset: Offset(0, 5),
                      ),
                    ],
                    image: DecorationImage(
                      image: NetworkImage(product.imageUrl ?? ''),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                // عنوان الكتاب
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    product.title,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),

                SizedBox(height: 8),

                // اسم المؤلف
                Text(
                  product.author ?? "غير معروف",
                  style: TextStyle(
                    color: inactiveColor,
                    fontSize: 18,
                  ),
                ),

                SizedBox(height: 15),
                // السعر والحالة
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          Text(
                            "السعر",
                            style: TextStyle(
                              color: inactiveColor,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            product.isFree ? "مجاني" : "دج ${product.price.toString()}",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        height: 40,
                        width: 1,
                        color: inactiveColor.withOpacity(0.3),
                      ),
                      Column(
                        children: [
                          Text(
                            "الحالة",
                            style: TextStyle(
                              color: inactiveColor,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(height: 5),
                          Container(
                            padding:
                                EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.green.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.green),
                            ),
                            child: Text(
                              "متوفر",
                              style: TextStyle(
                                color: Colors.green,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 25),

                // معلومات إضافية
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "معلومات الكتاب",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 15),
                      _buildInfoRow("عدد الصفحات", "${product.pages} صفحة"),
                      _buildInfoRow("اللغة", "العربية"),
                      _buildInfoRow("عدد التحميلات", "${product.downloads}"),
                    ],
                  ),
                ),

                SizedBox(height: 25),

                // وصف الكتاب
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "الوصف",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        product.description ?? "لا يوجد وصف لهذا الكتاب",
                        style: TextStyle(
                          color: inactiveColor,
                          fontSize: 16,
                          height: 1.5,
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 30),

                // أزرار الإجراء
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: activeColor,
                            padding: EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            "إضافة إلى السلة",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 15),
                      Container(
                        decoration: BoxDecoration(
                          color: cardColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.shopping_cart_outlined,
                              color: Colors.white, size: 30),
                          padding: EdgeInsets.all(15),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            value,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              color: inactiveColor,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}