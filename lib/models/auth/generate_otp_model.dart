class GenerateOTPModel{
  final String status;
  final String message;
  final OTPdata data;

  GenerateOTPModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory GenerateOTPModel.fromJSON({required Map<String, dynamic> json}){
    return GenerateOTPModel(
      status: json.containsKey('status') 
          ? json['status']??'NULL'
          : 'NULL',
      message: json.containsKey('message')
        ? json['message']??'NULL' 
          : 'NULL',
      data: OTPdata.fromJSON(json: json['data']),
    );
  }

}

class OTPdata{
  final String phone;
  final String otp;
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int v;

  OTPdata({
    required this.phone,
    required this.otp,
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory OTPdata.fromJSON({required Map<String, dynamic> json}){
    return OTPdata(
      phone: json.containsKey('phone')
          ? json['phone']??''
          : 'NULL',
      otp: json.containsKey('otp')
          ? json['otp']??'NULL'
          : 'NULL',
      id: json.containsKey('_id')
          ? json['_id']??'NULL'
          : 'NULL',
      createdAt: json.containsKey('createdAt')
        ? json['createdAt'] != null ? DateTime.parse(json['createdAt']) : DateTime(0)
        : DateTime(0),
      updatedAt:  json.containsKey('createdAt')
          ? json['createdAt'] != null ? DateTime.parse(json['createdAt']) : DateTime(0)
          : DateTime(0),
      v:json.containsKey('__v')
        ? json['__v'] ?? 0
        : 0,
    );
  }
}