class ProductRequests {
  final bool status;
  final String message;
  final List<Product> data;

  const ProductRequests({
    required this.status,
    required this.message,
    required this.data,
  });

  factory ProductRequests.fromJSON({required Map<String, dynamic> json}) {
    List<Product> products = [];

    if (json['body'].containsKey('data')) {
      print('Data found in JSON');
      products = List.from(json['body']['data'])
          .map((e) => Product.fromJSON(json: e))
          .toList();
    } else {
      print('No data key in JSON');
    }

    var productRequests = ProductRequests(
      status: json.containsKey('status') ? json['status'] ?? false : false,
      message: json.containsKey('message') ? json['message'] ?? 'NULL' : 'NULL',
      data: products,
    );

    print("Data: ${productRequests.data}");

    print("ProductRequests model: $productRequests");

    return productRequests;
  }
}

class Product {
  final String id;
  final String name;
  final String description;
  final int price;
  final int discountedPrice;
  final List<dynamic> images;
  final List<Review> reviews;
  final String createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int v;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.discountedPrice,
    required this.images,
    required this.reviews,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory Product.fromJSON({required Map<String, dynamic> json}) {
    String productId = json.containsKey('_id') ? json['_id'] : "NULL";
    print("Creating Product with ID: $productId");
    print("Product details: $json"); // Print the entire product data
    List<Review> reviews = [];
    for (int i = 0; i < json['reviews'].length; i++) {
      reviews.add(Review.fromJSON(json: json['reviews'][i]));
    }
    return Product(
      id: json.containsKey('_id') ? json['_id'] : "NULL",
      name: json.containsKey('name') ? json['name'] : "NULL",
      description:
          json.containsKey('description') ? json['description'] : "NULL",
      price:
          json.containsKey('price') ? int.parse(json['price'].toString()) : 0,
      discountedPrice: json.containsKey('discountedPrice')
          ? int.parse(json['discountedPrice'].toString())
          : 0,
      images: json.containsKey('images') ? json['images'] : [],
      reviews: reviews,
      createdBy: json.containsKey('createdBy') ? json['createdBy'] : "NULL",
      createdAt: json.containsKey('createdAt')
          ? json['createdAt'] != null
              ? DateTime.parse(json['createdAt'])
              : DateTime(0)
          : DateTime(0),
      updatedAt: json.containsKey('createdAt')
          ? json['createdAt'] != null
              ? DateTime.parse(json['createdAt'])
              : DateTime(0)
          : DateTime(0),
      v: json.containsKey('__v') ? json['__v'] ?? 0 : 0,
    );
  }
}


class Review {
  final String id;
  final String userid;
  final String name;
  final String profilePicture;
  final String starRating;
  final String reviewText;
  final String createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int v;

  const Review({
    required this.id,
    required this.userid,
    required this.name,
    required this.profilePicture,
    required this.starRating,
    required this.reviewText,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory Review.fromJSON({required Map<String, dynamic> json}) {
    return Review(
      id: json.containsKey('_id') ? json['_id'] ?? "NULL" : "NULL",
      userid: json.containsKey('userid') ? json['userid'] ?? "NULL" : "NULL",
      name: json.containsKey('name') ? json['name'] ?? "NULL" : "NULL",
      profilePicture:
          json.containsKey('profilePicture') ? json['profilePicture'] : "NULL",
      starRating: json.containsKey('starRating')
          ? json['starRating'].toString()
          : "NULL",
      reviewText: json.containsKey('reviewText')
          ? json['reviewText'].toString()
          : "NULL",
      createdAt: json.containsKey('createdAt')
          ? json['createdAt'] != null
              ? DateTime.parse(json['createdAt'])
              : DateTime(0)
          : DateTime(0),
      updatedAt: json.containsKey('createdAt')
          ? json['createdAt'] != null
              ? DateTime.parse(json['createdAt'])
              : DateTime(0)
          : DateTime(0),
      v: json.containsKey('__v') ? json['__v'] ?? 0 : 0,
      createdBy: json.containsKey('createdBy') ? json['createdBy'] : "",
    );
  }
}
