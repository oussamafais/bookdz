import 'package:bookdz/modules/product_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProductService {
  final supabase = Supabase.instance.client;
  
  Stream<List<Product>> getProductsStream() {
    return supabase
        .from('products')
        .stream(primaryKey: ['id'])
        .map((data) => data.map((json) => Product.fromJson(json)).toList());
  }
}