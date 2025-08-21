class KycDetailModel {
  final bool status;
  final int subCode;
  final String message;
  final String error;
  final KycData items;

  KycDetailModel({
    required this.status,
    required this.subCode,
    required this.message,
    required this.error,
    required this.items,
  });

  factory KycDetailModel.fromJson(Map<String, dynamic> json) {
    return KycDetailModel(
      status: json['status'],
      subCode: json['subCode'],
      message: json['message'],
      error: json['error'] ?? '',
      items: KycData.fromJson(json['item']),
    );
  }
}

class KycData {
  final String id;
  final String userId;
  final String aadhaarNumber;
  final String aadhaarFront;
  final String aadhaarBack;
  final String? panNumber; // Optional because it is missing in your JSON
  final String panImage;
  final String accountNumber;
  final String ifscCode;
  final String bankName;
  final String branchName;
  final String statement6Month;
  final String cancelCheque;
  final String status;
  final String createdAt;
  final String updatedAt;

  KycData({
    required this.id,
    required this.userId,
    required this.aadhaarNumber,
    required this.aadhaarFront,
    required this.aadhaarBack,
    this.panNumber,
    required this.panImage,
    required this.accountNumber,
    required this.ifscCode,
    required this.bankName,
    required this.branchName,
    required this.statement6Month,
    required this.cancelCheque,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory KycData.fromJson(Map<String, dynamic> json) {
    return KycData(
      id: json['_id'] ?? '',
      userId: json['userId'] ?? '',
      aadhaarNumber: json['aadhaarNumber'] ?? '',
      aadhaarFront: json['aadhaarFront'] ?? '',
      aadhaarBack: json['aadhaarBack'] ?? '',
      panNumber: json['panNumber'], // optional
      panImage: json['panImage'] ?? '',
      accountNumber: json['accountNumber'] ?? '',
      ifscCode: json['ifscCode'] ?? '',
      bankName: json['bankName'] ?? '',
      branchName: json['branchName'] ?? '',
      statement6Month: json['statement6Month'] ?? '',
      cancelCheque: json['cancelCheque'] ?? '',
      status: json['status'] ?? '',
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
    );
  }
}
