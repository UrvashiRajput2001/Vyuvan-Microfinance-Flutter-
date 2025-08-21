class LoanResponse {
  final bool status;
  final int subCode;
  final String message;
  final String? error;
  final LoanItems items;

  LoanResponse({
    required this.status,
    required this.subCode,
    required this.message,
    this.error,
    required this.items,
  });

  factory LoanResponse.fromJson(Map<String, dynamic> json) {
    return LoanResponse(
      status: json['status'],
      subCode: json['subCode'],
      message: json['message'],
      error: json['error'],
      items: LoanItems.fromJson(json['item']),
    );
  }
}

class LoanItems {
  final List<LoanData> loanData;

  LoanItems({required this.loanData});

  factory LoanItems.fromJson(Map<String, dynamic> json) {
    var list = json['loanData'] as List;
    return LoanItems(
      loanData: list.map((item) => LoanData.fromJson(item)).toList(),
    );
  }
}

class LoanData {
  final String id;
  final int loanAmount;
  final String status;
  final DateTime? emiStartDate;
  final int totalAmount;
  final int paidAmount;
  final String applyDate;
  final String? frequency;
  final int? duration;

  LoanData({
    required this.id,
    required this.loanAmount,
    required this.status,
    this.emiStartDate,
    required this.totalAmount,
    required this.paidAmount,
    required this.applyDate,
    this.frequency,
    this.duration,
  });

  factory LoanData.fromJson(Map<String, dynamic> json) {
    return LoanData(
      id: json['_id'],
      loanAmount: json['loanAmount'],
      status: json['status'],
      emiStartDate: json['emiStartDate'] != null
          ? DateTime.tryParse(json['emiStartDate'])
          : null,
      totalAmount: json['totalAmount'],
      paidAmount: json['paidAmount'],
      applyDate: json['applyDate'] ?? '',
      frequency: json['frequency'] ?? '',
      duration: json['duration'] ?? 0,
    );
  }
}
