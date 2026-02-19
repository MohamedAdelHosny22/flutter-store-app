import 'package:store_app/models/rating_model.dart';

class ProductModel {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final RatingModel rating;

  ProductModel( {
    required this.rating,
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
  });

  factory ProductModel.fromJson(jsonData) {
    return ProductModel(
      id: int.parse(jsonData["id"].toString()),
      title: jsonData["title"],
      price: double.parse(jsonData["price"].toString()),
      description: jsonData["description"],
      category: jsonData["category"],
      image: jsonData["image"],
      rating: jsonData["rating"] == null
          ? RatingModel(rate: 0.0, count: 0)
          : RatingModel.fromJson(jsonData["rating"]),

    );
  }
}
