class BannerRequests {
  final bool status;
  final String message;
  final List<Banner> data;

  const BannerRequests({
    required this.status,
    required this.message,
    required this.data,
  });

  factory BannerRequests.fromJSON({required Map<String, dynamic> json}) {
    List<Banner> products = [];
    if (json.containsKey('data')) {
      json['data'].forEach((prod) {
        products.add(Banner.fromJSON(json: prod));
      });
    }

    return BannerRequests(
      status: json.containsKey('status') ? json['status'] ?? false : false,
      message: json.containsKey('message') ? json['message'] ?? 'NULL' : 'NULL',
      data: products,
    );
  }
}

class Banner {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final String createdBy;
  final DateTime createdAt;
  final int v;

  const Banner({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.createdBy,
    required this.createdAt,
    required this.v,
  });

  factory Banner.fromJSON({required Map<String, dynamic> json}) {
    return Banner(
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
