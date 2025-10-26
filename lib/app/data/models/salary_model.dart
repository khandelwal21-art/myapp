
class Salary {
  final String id;
  final String employeeId;
  final double amount;
  final DateTime payDate;

  Salary({
    required this.id,
    required this.employeeId,
    required this.amount,
    required this.payDate,
  });

  factory Salary.fromJson(Map<String, dynamic> json) {
    return Salary(
      id: json['id'],
      employeeId: json['employeeId'],
      amount: (json['amount'] as num).toDouble(),
      payDate: DateTime.parse(json['payDate']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'employeeId': employeeId,
      'amount': amount,
      'payDate': payDate.toIso8601String(),
    };
  }
}
