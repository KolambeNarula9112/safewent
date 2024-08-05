class VerifyContact {
  bool? success;
  String? message;
  List<RegisteredNumbers>? registeredNumbers;

  VerifyContact({this.success, this.message, this.registeredNumbers});

  VerifyContact.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['registeredNumbers'] != null) {
      registeredNumbers = <RegisteredNumbers>[];
      json['registeredNumbers'].forEach((v) {
        registeredNumbers!.add(new RegisteredNumbers.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['message'] = this.message;
    if (this.registeredNumbers != null) {
      data['registeredNumbers'] =
          this.registeredNumbers!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class RegisteredNumbers {
  String? phone;
  String? sId;

  RegisteredNumbers({this.phone, this.sId});

  RegisteredNumbers.fromJson(Map<String, dynamic> json) {
    phone = json['phone'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['phone'] = this.phone;
    data['_id'] = this.sId;
    return data;
  }
}
