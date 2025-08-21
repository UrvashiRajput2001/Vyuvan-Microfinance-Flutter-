class LoanDetailsResponse {
  final bool status;
  final int subCode;
  final String message;
  final String error;
  final Loan? item;

  LoanDetailsResponse({
    required this.status,
    required this.subCode,
    required this.message,
    required this.error,
    required this.item,
  });

  factory LoanDetailsResponse.fromJson(Map<String, dynamic> json) {
    return LoanDetailsResponse(
      status: json['status'] ?? false,
      subCode: json['subCode'] ?? 0,
      message: json['message'] ?? '',
      error: json['error'] ?? '',
      item: json['item'] != null ? Loan.fromJson(json['item']) : null,
    );
  }
}

class Loan {
  final String id;
  final String userId;
  final int loanAmount;
  final int durationValue;
  final int interestRate;
  final int emis;
  final int totalInterest;
  final int totalAmount;
  final int processingFees;
  final int totalPayable;
  final DateTime emiStartDate;
  final String frequency;
  final List<Installment> installments;
  final String status;
  final String loanNumber;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int totalEMIs;
  final int paidEMIs;
  final int unpaidEMIs;
  final int? remainingAmount;

  Loan({
    required this.id,
    required this.userId,
    required this.loanAmount,
    required this.durationValue,
    required this.interestRate,
    required this.emis,
    required this.totalInterest,
    required this.totalAmount,
    required this.processingFees,
    required this.totalPayable,
    required this.emiStartDate,
    required this.frequency,
    required this.installments,
    required this.status,
    required this.loanNumber,
    required this.createdAt,
    required this.updatedAt,
    required this.totalEMIs,
    required this.paidEMIs,
    required this.unpaidEMIs,
    required this.remainingAmount,
  });

  factory Loan.fromJson(Map<String, dynamic> json) {
    return Loan(
      id: json['_id'] ?? '',
      userId: json['userId'] ?? '',
      loanAmount: json['loanAmount'] ?? 0,
      durationValue: json['durationValue'] ?? 0,
      interestRate: json['interestRate'] ?? 0,
      emis: json['emis'] ?? 0,
      totalInterest: json['totalInterest'] ?? 0,
      totalAmount: json['totalAmount'] ?? 0,
      processingFees: json['processingFees'] ?? 0,
      totalPayable: json['totalPayable'] ?? 0,
      emiStartDate: DateTime.parse(json['emiStartDate']),
      frequency: json['frequency'] ?? '',
      installments: json['installments'] != null
          ? List<Installment>.from(
          json['installments'].map((x) => Installment.fromJson(x)))
          : [],
      status: json['status'] ?? '',
      loanNumber: json['loanNumber'].toString(),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      totalEMIs: json['totalEMIs'] ?? 0,
      paidEMIs: json['paidEMIs'] ?? 0,
      unpaidEMIs: json['unpaidEMIs'] ?? 0,
      remainingAmount: json['remainingAmount'],
    );
  }
}

class Installment {
  final int emiNumber;
  final int amount;
  final String dueDate;
  final String status;
  final String? paymentMode;
  final int penaltyAmount;
  final bool isPaid;
  final String id;
  final String updatedAt;

  Installment({
    required this.emiNumber,
    required this.amount,
    required this.dueDate,
    required this.status,
    this.paymentMode,
    required this.penaltyAmount,
    required this.isPaid,
    required this.id,
    required this.updatedAt,
  });

  factory Installment.fromJson(Map<String, dynamic> json) {
    return Installment(
      emiNumber: json['emiNumber'] ?? 0,
      amount: json['amount'] ?? 0,
      dueDate: json['dueDate'] ?? '',
      status: json['status'] ?? '',
      paymentMode: json['paymentMode'],
      penaltyAmount: json['penaltyAmount'] ?? 0,
      isPaid: json['isPaid'] ?? false,
      id: json['_id'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
    );
  }
}
