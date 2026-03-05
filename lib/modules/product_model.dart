class Product {
  final String id;
  final String title;
  final String? subtitle;
  final double price;
  final String? imageUrl;
  final String pdfUrl;
  final String? author;
  final int pages;
  final bool isFree;
  final int downloads;
  final String? category;
  final String? description;

  Product({
    required this.id,
    required this.title,
    this.subtitle,
    required this.price,
    this.imageUrl,
    required this.pdfUrl,
    required this.author,
    required this.pages,
    required this.isFree,
    required this.downloads,
    this.category,
    this.description,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      subtitle: json['subtitle'],
      price: (json['price'] ?? 0).toDouble(),
      imageUrl: json['image_url'],
      pdfUrl: json['pdf_url'],
      author: json['author'],
      pages: json['pages'] ?? 0,
      isFree: json['is_free'] ?? false,
      downloads: json['downloads'] ?? 0,
      category: json['category'],
      description: json['description'],
    );
  }
}
