class ProductModel {
  final String description;
  final String id;
  final String name;
  final String image;
  final double price;
  int? count;
  final List<String> sizes;

  ProductModel(
      {required this.description,
      required this.id,
      required this.name,
      required this.image,
      required this.price,
      this.count,
      required this.sizes});

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    List<String> sizes = [];
    for (var element in json['size']) {
      sizes.add(element);
    }
    return ProductModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      image: json['image'],
      price: double.parse(json['price'].toString()),
      count: json['count'],
      sizes: sizes,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "description": description,
      "image": image,
      "price": price,
      "count": count,
      "size": sizes,
    };
  }
}
