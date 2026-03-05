import 'package:flutter/material.dart';

class ShowDialogSearch extends StatelessWidget {
  const ShowDialogSearch({super.key});

  // دالة منفصلة لعرض الـ Dialog
  static void show(BuildContext context) {
      final Color bg = const Color.fromRGBO(30, 30, 42, 1.000);

    showDialog(
      //barrierColor: Colors.red,
      
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: bg,
          title: const Text('بحث',style: TextStyle(color: Colors.white),textAlign: TextAlign.end,),
          content: const TextField(
            decoration: InputDecoration(
              hintText: 'أدخل كلمة البحث...',
              border: OutlineInputBorder(),
            ),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () {
                // تنفيذ البحث هنا
                Navigator.of(context).pop();
              },
              child: const Text('بحث'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // هذا الـ Widget يمكن استخدامه كزر لعرض الـ Dialog
    return ElevatedButton(
      onPressed: () {
        show(context); // استدعاء الدالة لعرض الـ Dialog
      },
      child: const Text('فتح نافذة البحث'),
    );
  }
}