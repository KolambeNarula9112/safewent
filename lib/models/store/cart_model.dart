class CartModel{
  String status;
  String message;
  CartData data;

  CartModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory CartModel.fromJSON({required Map<String, dynamic> json}){

    // print('cartmodel: $json');
    // print("cart model data : ${json['data']}");
    Map<String,dynamic> cartdata = {};
    if (json.containsKey('data')){
      if (json['data'] != null){
        if (json['data'].length != 0){
          if(json['data'] is List){
            cartdata = json['data'][0];
          } else{
            cartdata = json['data'];
          }
        }
      }
    }

    return CartModel(
        status: json.containsKey('status')
            ? json['status']??'NULL'
            : 'NULL',
        message: json.containsKey('message')
            ? json['message']??'NULL'
            : 'NULL',
        data: CartData.fromJSON(json: cartdata),
    );
  }

}

class CartData{
  String id;
  String userid;
  int v;
  DateTime createdAt;
  DateTime updatedAt;
  String createdBy;
  List<CartProduct> products;

  CartData({
    required this.id,
    required this.userid,
    required this.v,
    required this.createdAt,
    required this.updatedAt,
    required this.createdBy,
    required this.products,
  });

  factory CartData.fromJSON({required Map<String, dynamic> json}){
    List<CartProduct> cartProducts = <CartProduct>[];
    if (json.containsKey('products')){
      if (json['products']!= null){
        for (var pd in json['products']){
          cartProducts.add(CartProduct.fromJSON(json: pd));
        }
      }
    }
    
    return CartData(
      id : json.containsKey('_id')
          ? json['_id']?? 'NULL'
          : 'NULL',
      userid : json.containsKey('userid')
          ? json['userid']?? 'NULL'
          : 'NULL',
      v : json.containsKey('__v') 
          ? json['--v'] ?? 0
          : 0,
      createdAt : json.containsKey('createdAt') 
          ? DateTime.tryParse(json['createdAt'])?? DateTime(0)
          : DateTime(0),
      updatedAt : json.containsKey('updatedAt')
          ? DateTime.tryParse(json['updatedAt'])?? DateTime(0)
          : DateTime(0),
      createdBy : json.containsKey('createdBy') 
          ? json['createdBy']?? 'NULL'
          : 'NULL',
      products : cartProducts

    );
  }
}

class CartProduct {
  String id;
  String qty;
  DateTime updatedAt;

  CartProduct({
    required this.id,
    required this.qty,
    required this.updatedAt
  });

  factory CartProduct.fromJSON({required Map<String,dynamic> json}){
    return CartProduct(
        id: json.containsKey('id') ? json['id'] ?? 'NULL' : 'NULL',
        qty: json.containsKey('qty') ? json['qty'] ?? 'NULL' : 'NULL',
        updatedAt: json.containsKey('updatedAt')
            ? DateTime.tryParse(json['updatedAt'])??DateTime(0)
            : DateTime(0),
    );
  }
}