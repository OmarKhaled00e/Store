import 'package:store/core/model/rating_model.dart';

class ProductModel {
  final dynamic id;
  final String title;
  final double price;
  final String description;
  final String image;
  final RatingModel rating;
   final String category;
  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
    required this.rating,
    required this.category,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      price: double.tryParse(json['price'].toString()) ?? 0.0, 
      description: json['description'],
      image: json['image'],
      rating: RatingModel.fromJson(json['rating']),
      category: json['category'],
    );
  }
}
