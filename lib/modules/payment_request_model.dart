// payment_request_model.dart
 

import 'package:flutter/material.dart';

enum PaymentMethod {
  binance,
  baridi_mob,
}

enum PaymentStatus {
  pending,     // قيد الانتظار
  completed,   // مكتمل
  cancelled,   // ملغي
}

extension PaymentStatusExtension on PaymentStatus {
  String get arabicName {
    switch (this) {
      case PaymentStatus.pending:
        return 'قيد الانتظار';
      case PaymentStatus.completed:
        return 'مكتمل';
      case PaymentStatus.cancelled:
        return 'ملغي';
    }
  }

  Color get color {
    switch (this) {
      case PaymentStatus.pending:
        return const Color(0xFFFFB703); // برتقالي
      case PaymentStatus.completed:
        return const Color(0xFF06D6A0); // أخضر
      case PaymentStatus.cancelled:
        return Colors.red; // أحمر
    }
  }
}

extension PaymentMethodExtension on PaymentMethod {
  String get arabicName {
    switch (this) {
      case PaymentMethod.binance:
        return 'Binance';
      case PaymentMethod.baridi_mob:
        return 'بريدي موب';
    }
  }

  IconData get icon {
    switch (this) {
      case PaymentMethod.binance:
        return Icons.currency_bitcoin;
      case PaymentMethod.baridi_mob:
        return Icons.account_balance_wallet;
    }
  }
}

class PaymentRequest {
  final String id;
  final String userId;
  final String userName;
  final String userEmail;
  final String paymentId; // رقم العملية (Transaction ID)
  final PaymentMethod paymentMethod;
  final double amount;
  final int points; // عدد النقاط المطلوبة
  final PaymentStatus status;
  final DateTime createdAt;
  final String? notes; // ملاحظات إضافية

  PaymentRequest({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userEmail,
    required this.paymentId,
    required this.paymentMethod,
    required this.amount,
    required this.points,
    required this.status,
    required this.createdAt,
    this.notes,
  });

  // للاستخدام مع Firebase/Supabase
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'userName': userName,
      'userEmail': userEmail,
      'paymentId': paymentId,
      'paymentMethod': paymentMethod.index,
      'amount': amount,
      'points': points,
      'status': status.index,
      'createdAt': createdAt.toIso8601String(),
      'notes': notes,
    };
  }

  factory PaymentRequest.fromJson(Map<String, dynamic> json) {
    return PaymentRequest(
      id: json['id'],
      userId: json['userId'],
      userName: json['userName'],
      userEmail: json['userEmail'],
      paymentId: json['paymentId'],
      paymentMethod: PaymentMethod.values[json['paymentMethod']],
      amount: json['amount'],
      points: json['points'],
      status: PaymentStatus.values[json['status']],
      createdAt: DateTime.parse(json['createdAt']),
      notes: json['notes'],
    );
  }
}