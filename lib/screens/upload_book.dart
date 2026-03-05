import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AddBookPage extends StatefulWidget {
  @override
  State<AddBookPage> createState() => _AddBookPageState();
}

class _AddBookPageState extends State<AddBookPage> {
  final supabase = Supabase.instance.client;

  final titleController = TextEditingController();
  final priceController = TextEditingController();

  File? imageFile;
  File? pdfFile;
  final Color activeColor = const Color.fromRGBO(246, 55, 63, 1.000);
  final Color inactiveColor = const Color.fromRGBO(160, 160, 204, 1.000);

  bool imgisupload = false;
  bool loading = false;

  /// اختيار صورة
  Future pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        imageFile = File(picked.path);
        imgisupload = true;
      });
    }
  }

  /// اختيار PDF
  Future pickPdf() async {
    final result = await FilePicker.platform
        .pickFiles(type: FileType.custom, allowedExtensions: ['pdf']);

    if (result != null) {
      setState(() {
        pdfFile = File(result.files.single.path!);
      });
    }
  }

  /// رفع البيانات
  Future uploadBook() async {
    if (imageFile == null || pdfFile == null) return;

    setState(() => loading = true);

    try {
      /// رفع الصورة
      final imagePath = "books/${DateTime.now().millisecondsSinceEpoch}.jpg";

      await supabase.storage.from('book_images').upload(imagePath, imageFile!);

      final imageUrl =
          supabase.storage.from('book_images').getPublicUrl(imagePath);

      /// رفع PDF
      final pdfPath = "pdfs/${DateTime.now().millisecondsSinceEpoch}.pdf";

      await supabase.storage.from('book_pdfs').upload(pdfPath, pdfFile!);

      final pdfUrl = supabase.storage.from('book_pdfs').getPublicUrl(pdfPath);

      /// حفظ البيانات في الجدول
      await supabase.from('products').insert({
        "title": titleController.text,
        "price": double.parse(priceController.text),
        "image_url": imageUrl,
        "pdf_url": pdfUrl,
        "is_free": false
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("تم رفع الكتاب بنجاح")));
    } catch (e) {
      print(e);
    }

    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("إضافة كتاب")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(labelText: "اسم الكتاب"),
            ),
            TextField(
              controller: priceController,
              decoration: InputDecoration(labelText: "السعر"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: pickImage,
              child: Text(imgisupload? "تم رفع الصورة":"رفع الصورة",),
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all(
                  imgisupload ? activeColor : inactiveColor,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: pickPdf,
              child: Text("اختيار PDF"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: loading ? null : uploadBook,
              child: Text("رفع الكتاب"),
            )
          ],
        ),
      ),
    );
  }
}
