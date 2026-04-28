// ============================================================
// transaction_model.dart — Khan Expense Management
// Core data model for income and expense transactions
// ============================================================

import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// All predefined expense categories + cashback
enum TransactionCategory {
  electricityBill,
  gasBill,
  grocery,
  houseMaintenance,
  carMaintenance,
  bikeMaintenance,
  internetBill,
  debtLoans,
  medicalBills,
  shopping,
  outings,
  fuel,
  other,
  cashback,
  income,
}

extension TransactionCategoryExt on TransactionCategory {
  String get displayName {
    switch (this) {
      case TransactionCategory.electricityBill:  return 'Electricity Bill';
      case TransactionCategory.gasBill:          return 'Gas Bill';
      case TransactionCategory.grocery:          return 'Grocery';
      case TransactionCategory.houseMaintenance: return 'House Maintenance';
      case TransactionCategory.carMaintenance:   return 'Car Maintenance';
      case TransactionCategory.bikeMaintenance:  return 'Bike Maintenance';
      case TransactionCategory.internetBill:     return 'Internet Bill';
      case TransactionCategory.debtLoans:        return 'Debt / Loans';
      case TransactionCategory.medicalBills:     return 'Medical Bills';
      case TransactionCategory.shopping:         return 'Shopping';
      case TransactionCategory.outings:          return 'Outings';
      case TransactionCategory.fuel:             return 'Fuel';
      case TransactionCategory.other:            return 'Other Expenses';
      case TransactionCategory.cashback:         return 'Cashback';
      case TransactionCategory.income:           return 'Income';
    }
  }

  String get emoji {
    switch (this) {
      case TransactionCategory.electricityBill:  return '⚡';
      case TransactionCategory.gasBill:          return '🔥';
      case TransactionCategory.grocery:          return '🛒';
      case TransactionCategory.houseMaintenance: return '🏠';
      case TransactionCategory.carMaintenance:   return '🚗';
      case TransactionCategory.bikeMaintenance:  return '🏍️';
      case TransactionCategory.internetBill:     return '🌐';
      case TransactionCategory.debtLoans:        return '💳';
      case TransactionCategory.medicalBills:     return '🏥';
      case TransactionCategory.shopping:         return '🛍️';
      case TransactionCategory.outings:          return '🎉';
      case TransactionCategory.fuel:             return '⛽';
      case TransactionCategory.other:            return '📦';
      case TransactionCategory.cashback:         return '💰';
      case TransactionCategory.income:           return '💵';
    }
  }

  Color get color {
    final idx = TransactionCategory.values.indexOf(this);
    return AppTheme.categoryColors[idx % AppTheme.categoryColors.length];
  }

  IconData get icon {
    switch (this) {
      case TransactionCategory.electricityBill:  return Icons.electric_bolt_rounded;
      case TransactionCategory.gasBill:          return Icons.local_fire_department_rounded;
      case TransactionCategory.grocery:          return Icons.shopping_cart_rounded;
      case TransactionCategory.houseMaintenance: return Icons.home_repair_service_rounded;
      case TransactionCategory.carMaintenance:   return Icons.directions_car_rounded;
      case TransactionCategory.bikeMaintenance:  return Icons.two_wheeler_rounded;
      case TransactionCategory.internetBill:     return Icons.wifi_rounded;
      case TransactionCategory.debtLoans:        return Icons.credit_card_rounded;
      case TransactionCategory.medicalBills:     return Icons.local_hospital_rounded;
      case TransactionCategory.shopping:         return Icons.shopping_bag_rounded;
      case TransactionCategory.outings:          return Icons.celebration_rounded;
      case TransactionCategory.fuel:             return Icons.local_gas_station_rounded;
      case TransactionCategory.other:            return Icons.category_rounded;
      case TransactionCategory.cashback:         return Icons.monetization_on_rounded;
      case TransactionCategory.income:           return Icons.account_balance_wallet_rounded;
    }
  }

  /// Whether this category is an income/credit type
  bool get isCredit => this == TransactionCategory.income || this == TransactionCategory.cashback;

  /// Whether this is a recurring-able category
  bool get canRecur {
    return [
      TransactionCategory.electricityBill,
      TransactionCategory.gasBill,
      TransactionCategory.internetBill,
      TransactionCategory.houseMaintenance,
      TransactionCategory.debtLoans,
    ].contains(this);
  }

  String get name => toString().split('.').last;
  static TransactionCategory fromName(String name) =>
      TransactionCategory.values.firstWhere((e) => e.name == name,
          orElse: () => TransactionCategory.other);
}

/// Main transaction model (both income & expense)
class TransactionModel {
  final String id;
  final String title;
  final double amount;
  final TransactionCategory category;
  final DateTime date;
  final String? notes;
  final String? receiptPath;    // local path to attached image
  final bool isRecurring;
  final String? recurringId;    // groups recurring transactions

  TransactionModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    this.notes,
    this.receiptPath,
    this.isRecurring = false,
    this.recurringId,
  });

  /// Positive amount for income/cashback, negative for expenses
  double get signedAmount => category.isCredit ? amount.abs() : -amount.abs();

  bool get isExpense => !category.isCredit;
  bool get isIncome  => category.isCredit;

  // ─── DB Serialization ─────────────────────────────────────
  Map<String, dynamic> toMap() => {
    'id':           id,
    'title':        title,
    'amount':       amount,
    'category':     category.name,
    'date':         date.toIso8601String(),
    'notes':        notes,
    'receiptPath':  receiptPath,
    'isRecurring':  isRecurring ? 1 : 0,
    'recurringId':  recurringId,
  };

  factory TransactionModel.fromMap(Map<String, dynamic> map) => TransactionModel(
    id:           map['id'],
    title:        map['title'],
    amount:       (map['amount'] as num).toDouble(),
    category:     TransactionCategoryExt.fromName(map['category']),
    date:         DateTime.parse(map['date']),
    notes:        map['notes'],
    receiptPath:  map['receiptPath'],
    isRecurring:  map['isRecurring'] == 1,
    recurringId:  map['recurringId'],
  );

  TransactionModel copyWith({
    String? id, String? title, double? amount,
    TransactionCategory? category, DateTime? date,
    String? notes, String? receiptPath,
    bool? isRecurring, String? recurringId,
  }) => TransactionModel(
    id:          id          ?? this.id,
    title:       title       ?? this.title,
    amount:      amount      ?? this.amount,
    category:    category    ?? this.category,
    date:        date        ?? this.date,
    notes:       notes       ?? this.notes,
    receiptPath: receiptPath ?? this.receiptPath,
    isRecurring: isRecurring ?? this.isRecurring,
    recurringId: recurringId ?? this.recurringId,
  );

  @override
  String toString() => 'Transaction($title, $amount, ${category.displayName})';
}
