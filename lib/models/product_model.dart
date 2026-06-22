class ProductModel {

  final String id;
  final String name;
  final String price;
  final String image;
  final String description;

  ProductModel({

    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.description,

  });

  factory ProductModel.fromJson(Map<String, dynamic> json){

    return ProductModel(

      id: json['id'],
      name: json['name'],
      price: json['price'],
      image: json['image'],
      description: json['description'],

    );
  }
}