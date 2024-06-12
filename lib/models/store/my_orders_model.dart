
class MyOrdersModel {
  final bool status;
  final String message;
  final List<OrdersModel> orders;

  const MyOrdersModel({required this.status, required this.message, required this.orders});
  
  factory MyOrdersModel.fromJSON({required Map<String,dynamic> json}){
    
    List<OrdersModel> odrs = <OrdersModel>[];
    
    // if(json.containsKey('data') && json['data'] != null && json['data'].length > 0){
    //   for (var odr in json['data']){
    //     odrs.add(OrdersModel.fromJSON(json: odr));
    //   }
    // }
    
    if (json['body'].containsKey('data')) {
      print('Data found in JSON');
      odrs = List.from(json['body']['data'])
          .map((e) => OrdersModel.fromJSON(json: e))
          .toList();
    } else {
      print('No data key in JSON');
    }

   var myOrdersModel = MyOrdersModel(
     status: json.containsKey('status') ? json['status'] ?? false : true,
     message: json.containsKey('message') ? json['message'] ?? 'NULL' : 'NULL',
     orders : odrs,
   ); 
    print("Data: ${myOrdersModel.orders}");

    print("ProductRequests model: $myOrdersModel");

    return myOrdersModel;
  }
}

class OrdersModel{
  final String transactionid;
  final String ordernumber;
  final DateTime? expectedDeliveryDate;
  final DateTime? actualDeliveryDate;
  final int orderAmount;
  final String shippingAddressId;
  final String status;
  final String customerId;
  final List<ProductModel> products;

  const OrdersModel({
    required this.transactionid,
    required this.ordernumber,
    required this.expectedDeliveryDate,
    required this.actualDeliveryDate,
    required this.orderAmount,
    required this.shippingAddressId,
    required this.status,
    required this.customerId,
    required this.products,
  });

  factory OrdersModel.fromJSON({required Map<String, dynamic> json}){
    List<ProductModel> pd = <ProductModel>[];
    if (json.containsKey('productList') && json['productList'] != null && json['productList'].length > 0){
      for (var p in json['productList']){
        pd.add(ProductModel.fromJSON(json: p));
      }
    }
    return OrdersModel(
      transactionid : json.containsKey('transactionid') ? json['transactionid'] ?? 'NULL' : 'NULL',
      ordernumber : json.containsKey('ordernumber') ? json['ordernumber'] ?? 'NULL' : 'NULL',
      expectedDeliveryDate : json.containsKey('expectedDeliveryDate') ? DateTime.tryParse(json['expectedDeliveryDate']) : null,
      actualDeliveryDate : json.containsKey('actualDeliveryDate') ? DateTime.tryParse(json['actualDeliveryDate']) : null,
      orderAmount : json.containsKey('orderAmount') ? json['orderAmount'] ?? 0 : 0,
      shippingAddressId : json.containsKey('shippingAddressId') ? json['shippingAddressId'] ?? 'NULL' : 'NULL',
      status : json.containsKey('status') ? json['status'] ?? 'NULL' : 'NULL',
      customerId : json.containsKey('customerId') ? json['customerId'] ?? 'NULL' : 'NULL',
      products: pd,
    );
  }
}

class ProductModel{
  final String name;
  final String description;
  final int price;
  final int discountedPrice;
  final String images;

  const ProductModel({
    required this.name,
    required this.description,
    required this.price,
    required this.discountedPrice,
    required this.images,
  });

  factory ProductModel.fromJSON({required Map<String, dynamic> json}){
    return ProductModel(
      name: json.containsKey('name') ? json['name']?? 'NULL' : 'NULL',
      description  : json.containsKey('description') ? json['description']?? 'NULL' : 'NULL',
      price  : json.containsKey('price') ? json['price']?? 0 : 0,
      discountedPrice  : json.containsKey('discountedPrice') ? json['discountedPrice']?? 0 : 0,
      images  : json.containsKey('images') ? json['images'].length > 0 ? json['images'][0] : 'NULL' : 'NULL',
    );
  }
}