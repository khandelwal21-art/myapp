import 'package:flutter/material.dart';

enum ExpenseCategory {
  food(displayName: 'Food', 
  icon: Icons.fastfood, 
  color: Colors.orange),
  transport(displayName: 'Transport', icon: Icons.directions_bus, color: Colors.blue),
  shopping(displayName: 'Shopping', icon: Icons.shopping_bag, color: Colors.purple),
  entertainment(displayName: 'Entertainment', icon: Icons.movie, color: Colors.red),
  health(displayName: 'Health', icon: Icons.local_hospital, color: Colors.green),
  other(displayName: 'Other', icon: Icons.miscellaneous_services, color: Colors.grey);

  const ExpenseCategory({
    required this.displayName,
    required this.icon,
    required this.color,
  });

  final String displayName;
  final IconData icon;
  final Color color;
}

class Expense {
  final String id;
  final ExpenseCategory category;
  final double amount;
  final String description;
  final DateTime timestamp;

  Expense({
    required this.id,
    required this.category,
    required this.amount,
    required this.description,
    required this.timestamp,
  });

  // Add fromJson and toJson methods to make the model serializable
  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['id'],
      category: ExpenseCategory.values.firstWhere((e) => e.name == json['category']),
      amount: (json['amount'] as num).toDouble(),
      description: json['description'],
      timestamp: DateTime.parse(json['timestamp']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category': category.name,
      'amount': amount,
      'description': description,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}
