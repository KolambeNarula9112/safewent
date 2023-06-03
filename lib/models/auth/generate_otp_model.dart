class GenerateOTPModel{
  final String status;
  final String message;

  GenerateOTPModel({
    required this.status,
    required this.message,
  });

  factory GenerateOTPModel.fromJSON({required Map<String, dynamic> json}){
    return GenerateOTPModel(
      status: json.containsKey('status') 
          ? json['status']??'NULL'
          : 'NULL',
      message: json.containsKey('message')
        ? json['message']??'NULL' 
          : 'NULL',
    );
  }
}