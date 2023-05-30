// {
//   status: Success,
//   message: Orders of user fetched Successfully!,
//   data: [
//     {
//       _id: 646c81dd9a85ec9aa2508c08,
//       productList: [
//         63f606d4911a357872183149,
//       ],
//       transactionid: 646c81b89a85ec9aa2508c06,
//       ordernumber: ORD0005,
//       expectedDeliveryDate: , actualDeliveryDate: ,
//       orderAmount: 17999,
//       shippingAddressId: 63f643f51b8280be23f97fb8,
//       status: Created,
//       customerId: 63ff0ed8b03519f0d77edb75,
//       createdBy: 63ff0ed8b03519f0d77edb75,
//       createdAt: 2023-05-23T09:05:33.368Z,
//       updatedAt: 2023-05-23T09:05:33.368Z,
//       __v: 0
//     }
//   ]
// }

class MyOrdersModel{
  final String status;
  final String message;
  final String orderid;
  final List<String> productList;
  final String transactionid;
  final String ordernumber;
  final String expectedDeliveryDate;
  final int orderAmount;
  final String shippingAddressId;
  final String orderStatus;
  final String customerId;
  final String createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;

  const MyOrdersModel({
    required this.status,
    required this.message,
    required this.orderid,
    required this.productList,
    required this.transactionid,
    required this.ordernumber,
    required this.expectedDeliveryDate,
    required this.orderAmount,
    required this.shippingAddressId,
    required this.orderStatus,
    required this.customerId,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
  });

  factory MyOrdersModel.fromJSON({required Map<String,dynamic> json}){
    List<String> products = <String>[];

    if (json.containsKey('data') &&
        json['data']!= null &&
        json['data'].length > 0 &&
        json['data'][0].containsKey('productList') &&
        json['data'][0]['productList'].length > 0
    )
    {
      products.addAll(List<String>.from(json['data'][0]['productList']));
    }

    bool dataExists = json.containsKey('data') &&
        json['data']!= null &&
        json['data'].length > 0;

    return MyOrdersModel(
      status : json.containsKey('status')? json['status']?? 'NULL' : 'NULL',
      message : json.containsKey('message')? json['message']?? 'NULL' : 'NULL',

      orderid : dataExists && json['data'][0].containsKey('orderid')? json['data'][0]['orderid']?? 'NULL' : 'NULL',
      productList : products,
      transactionid : dataExists && json['data'][0].containsKey('transactionid')? json['data'][0]['transactionid']?? 'NULL' : 'NULL',
      ordernumber : dataExists && json['data'][0].containsKey('ordernumber')? json['data'][0]['ordernumber']?? 'NULL' : 'NULL',
      expectedDeliveryDate : dataExists && json['data'][0].containsKey('expectedDeliveryDate')? json['data'][0]['expectedDeliveryDate']?? 'NULL' : 'NULL',
      orderAmount : dataExists && json['data'][0].containsKey('orderAmount')? json['data'][0]['orderAmount']?? 0 : 0,
      shippingAddressId : dataExists && json['data'][0].containsKey('shippingAddressId')? json['data'][0]['shippingAddressId']?? 'NULL' : 'NULL',
      orderStatus : dataExists && json['data'][0].containsKey('orderStatus')? json['data'][0]['orderStatus']?? 'NULL' : 'NULL',
      customerId : dataExists && json['data'][0].containsKey('customerId')? json['data'][0]['customerId']?? 'NULL' : 'NULL',
      createdBy : dataExists && json['data'][0].containsKey('createdBy')? json['data'][0]['createdBy']?? 'NULL' : 'NULL',
      createdAt : dataExists && json['data'][0].containsKey('createdAt')? DateTime.tryParse(json['data'][0]['createdAt'])?? DateTime(2000) : DateTime(2000),
      updatedAt : dataExists && json['data'][0].containsKey('updatedAt')? DateTime.tryParse(json['data'][0]['updatedAt'])?? DateTime(2000) : DateTime(2000),
    );
  }
}