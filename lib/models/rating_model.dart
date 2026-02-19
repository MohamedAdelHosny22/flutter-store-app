class RatingModel{
  final double rate;
  final int count;

  RatingModel({required this.rate, required this.count});

  factory RatingModel.fromJson(jsonData) {
    return RatingModel(
      rate: double.parse(jsonData["rate"].toString()),
      count: int.parse(jsonData["count"].toString()),
    );
  }

}