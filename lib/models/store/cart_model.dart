class CartRequests {
  final bool status;
  final String message;
  final List<Cart> data;

  const CartRequests({
    required this.status,
    required this.message,
    required this.data,
  });

  factory CartRequests.fromJSON({required Map<String, dynamic> json}) {
    List<Cart> products = [];
    if (json.containsKey('data')) {
      json['data'].forEach((prod) {
        products.add(Cart.fromJSON(json: prod));
      });
    }

    return CartRequests(
      status: json.containsKey('status') ? json['status'] ?? false : false,
      message: json.containsKey('message') ? json['message'] ?? 'NULL' : 'NULL',
      data: products,
    );
  }
}

class Cart {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final String createdBy;
  final DateTime createdAt;
  final int v;

  const Cart({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.createdBy,
    required this.createdAt,
    required this.v,
  });

  factory Cart.fromJSON({required Map<String, dynamic> json}) {
    return Cart(
      id: json.containsKey('_id') ? json['_id'] ?? "NULL" : "NULL",
      title: json.containsKey('title') ? json['title'] ?? "NULL" : "NULL",
      description: json.containsKey('description')
          ? json['description'] ?? "NULL"
          : "NULL",
      imageUrl:
          json.containsKey('imageUrl') ? json['imageUrl'].toString() : "NULL",
      createdBy:
          json.containsKey('createdBy') ? json['createdBy'] ?? "NULL" : "NULL",
      createdAt: json.containsKey('createdAt')
          ? json['createdAt'] != null
              ? DateTime.parse(json['createdAt'])
              : DateTime(0)
          : DateTime(0),
      v: json.containsKey('__v') ? json['__v'] ?? 0 : 0,
    );
  }
}
