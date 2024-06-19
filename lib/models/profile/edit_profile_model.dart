class EditProfileModel {
  final bool status;
  final String message;
  final String data;
  final String name;
  final String email;
  final String bloodGroup;
  final String profilePicture;
  final String city;
  final String zipcode;
  final String showDetails;

  EditProfileModel({
    required this.status,
    required this.message,
    required this.data,
    required this.name,
    required this.email,
    required this.bloodGroup,
    required this.profilePicture,
    required this.city,
    required this.zipcode,
    required this.showDetails,
  });

  factory EditProfileModel.fromJSON({required Map<String, dynamic> json}) {
    return EditProfileModel(
      status: json.containsKey('status') ? json['status'] ?? false : false,
      message: json.containsKey('message') ? json['message'] ?? 'NULL' : 'NULL',
      data: json.containsKey('data') ? json['data'] ?? 'NULL' : 'NULL',
      name: json.containsKey('name') ? json['name'] ?? 'NULL' : 'NULL',
      email: json.containsKey('email') ? json['email'] ?? 'NULL' : 'NULL',
      bloodGroup: json.containsKey('bloodGroup') ? json['bloodGroup'] ?? 'NULL' : 'NULL',
      profilePicture: json.containsKey('profilePicture') ? json['profilePicture'] ?? 'NULL' : 'NULL',
      city: json.containsKey('city') ? json['city'] ?? 'NULL' : 'NULL',
      zipcode: json.containsKey('zipcode') ? json['zipcode'] ?? 'NULL' : 'NULL',
      showDetails: json.containsKey('showDetails') ? json['showDetails'] ?? "false" : "true", 
    );
  }
}

