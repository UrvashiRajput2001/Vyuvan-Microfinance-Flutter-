class FetchUserDetailsModel {
  final bool status;
  final int subCode;
  final String message;
  final String error;
  final UserData? item;

  FetchUserDetailsModel({
    required this.status,
    required this.subCode,
    required this.message,
    required this.error,
    required this.item,
  });

  factory FetchUserDetailsModel.fromJson(Map<String, dynamic> json) {
    return FetchUserDetailsModel(
      status: json['status'] ?? false,
      subCode: json['subCode'] ?? 0,
      message: json['message'] ?? '',
      error: json['error'] ?? '',
      item: json['item'] != null ? UserData.fromJson(json['item']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'subCode': subCode,
      'message': message,
      'error': error,
      'item': item?.toJson(),
    };
  }
}

class UserData {
  final String id;
  final String name;
  final String aadharNumber;
  final String email;
  final String? phone;
  final String? otp;
  final bool isVerified;
  final bool isAdharVerified;
  final bool bankAccountVerified;
  final String? bankAccountNumber;
  final String? bankIfsc;
  final String? bankAccountName;
  final String? documentType;
  final String? dateOfBirth;
  final String? gender;
  final String? house;
  final String? street;
  final String? district;
  final String? landmark;
  final String? state;
  final String? pincode;
  final String? role;
  final String? createdAt;
  final String? updatedAt;
  final int v;

  UserData({
    required this.id,
    required this.name,
    required this.aadharNumber,
    required this.email,
    this.phone,
    this.otp,
    required this.isVerified,
    required this.isAdharVerified,
    required this.bankAccountVerified,
    this.bankAccountNumber,
    this.bankIfsc,
    this.bankAccountName,
    this.documentType,
    this.dateOfBirth,
    this.gender,
    this.house,
    this.street,
    this.district,
    this.landmark,
    this.state,
    this.pincode,
    this.role,
    this.createdAt,
    this.updatedAt,
    required this.v,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      aadharNumber: json['adharnumber'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'],
      otp: json['otp'],
      isVerified: json['isVerified'] ?? false,
      isAdharVerified: json['isAdharVerified'] ?? false,
      bankAccountVerified: json['bankAccountVerified'] ?? false,
      bankAccountNumber: json['bankAccountNumber'],
      bankIfsc: json['bankIfsc'],
      bankAccountName: json['bankAccountName'],
      documentType: json['document_type'],
      dateOfBirth: json['date_of_birth'],
      gender: json['gender'],
      house: json['house'],
      street: json['street'],
      district: json['district'],
      landmark: json['landmark'],
      state: json['state'],
      pincode: json['pincode'],
      role: json['role'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      v: json['__v'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'otp': otp,
      'isVerified': isVerified,
      'isAdharVerified': isAdharVerified,
      'bankAccountVerified': bankAccountVerified,
      'bankAccountNumber': bankAccountNumber,
      'bankIfsc': bankIfsc,
      'bankAccountName': bankAccountName,
      'document_type': documentType,
      'date_of_birth': dateOfBirth,
      'gender': gender,
      'house': house,
      'street': street,
      'district': district,
      'landmark': landmark,
      'state': state,
      'pincode': pincode,
      'role': role,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': v,
    };
  }
}
