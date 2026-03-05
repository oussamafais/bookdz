import 'package:bookdz/modules/auth_wrapper.dart';
import 'package:bookdz/provider/cart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  await Supabase.initialize(
    url: 'https://etqmnobwqkjglnugkimr.supabase.co',
    anonKey: 'sb_publishable_bhK3ly_4EgboazPHkjTv8g_qlIQNIHS',
  );
  runApp(const BookStoreApp());
}

class BookStoreApp extends StatelessWidget {
  const BookStoreApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => Cart()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Book Store',
        home: AuthWrapper(),
        theme: ThemeData(
          fontFamily: 'no',
        ),
      ),
    );
  }
}

 