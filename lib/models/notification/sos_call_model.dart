class SosCalls {
  final String id;
  final String user;
  final String creatorNumber;
  final String creatorName;
  final String reasonText;
  final String notificationText;
  final String vehicleNumber;
  final DateTime createdAt;
  final int v;

  const SosCalls({
    required this.id,
    required this.user,
    required this.creatorNumber,
    required this.creatorName,
    required this.reasonText,
    required this.notificationText,
    required this.vehicleNumber,
    required this.createdAt,
    required this.v,
  });

  factory SosCalls.fromJSON({required Map<String, dynamic> json}) {
    return SosCalls(
      id: json.containsKey('_id') ? json['_id'] ?? "" : "",
      user: json.containsKey('user') ? json['user'] ?? "" : "",
      creatorNumber:
          json.containsKey('creatorNumber') ? json['creatorNumber'] ?? "" : "",
      creatorName:
          json.containsKey('creatorName') ? json['creatorName'].toString() : "",
      reasonText:
          json.containsKey('reasonText') ? json['reasonText'].toString() : "",
      notificationText: json.containsKey('notificationText')
          ? json['notificationText'].toString()
          : "",
      vehicleNumber: json.containsKey('vehicleNumber')
          ? json['vehicleNumber'].toString()
          : "",
      createdAt: json.containsKey('createdAt')
          ? json['createdAt'] != null
              ? DateTime.parse(json['createdAt'])
              : DateTime(0)
          : DateTime(0),
      v: json.containsKey('__v') ? json['__v'] ?? 0 : 0,
    );
  }
}
