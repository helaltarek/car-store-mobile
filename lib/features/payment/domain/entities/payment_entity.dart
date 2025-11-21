import 'package:equatable/equatable.dart';

class PaymentEntity extends Equatable {
  final int id;
  final int orderId;
  final int userId;
  final double amount;
  final String currency;
  final String paymentMethod;
  final String? paymentGateway;
  final String? transactionId;
  final String status;
  final DateTime? paymentDate;
  final String? notes;
  final Map<String, dynamic>? metadata;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const PaymentEntity({
    required this.id,
    required this.orderId,
    required this.userId,
    required this.amount,
    required this.currency,
    required this.paymentMethod,
    this.paymentGateway,
    this.transactionId,
    required this.status,
    this.paymentDate,
    this.notes,
    this.metadata,
    this.createdAt,
    this.updatedAt,
  });

  factory PaymentEntity.fromJson(Map<String, dynamic> json) {
    return PaymentEntity(
      id: json['id'] as int,
      orderId: json['order_id'] as int,
      userId: json['user_id'] as int,
      amount: double.parse(json['amount'].toString()),
      currency: json['currency'] as String,
      paymentMethod: json['payment_method'] as String,
      paymentGateway: json['payment_gateway'] as String?,
      transactionId: json['transaction_id'] as String?,
      status: json['status'] as String,
      paymentDate: json['payment_date'] != null
          ? DateTime.parse(json['payment_date'] as String)
          : null,
      notes: json['notes'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'order_id': orderId,
      'user_id': userId,
      'amount': amount,
      'currency': currency,
      'payment_method': paymentMethod,
      'payment_gateway': paymentGateway,
      'transaction_id': transactionId,
      'status': status,
      'payment_date': paymentDate?.toIso8601String(),
      'notes': notes,
      'metadata': metadata,
    };
  }

  PaymentEntity copyWith({
    int? id,
    int? orderId,
    int? userId,
    double? amount,
    String? currency,
    String? paymentMethod,
    String? paymentGateway,
    String? transactionId,
    String? status,
    DateTime? paymentDate,
    String? notes,
    Map<String, dynamic>? metadata,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PaymentEntity(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      userId: userId ?? this.userId,
      amount: amount ?? this.amount,
      currency: currency ?? this.currency,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentGateway: paymentGateway ?? this.paymentGateway,
      transactionId: transactionId ?? this.transactionId,
      status: status ?? this.status,
      paymentDate: paymentDate ?? this.paymentDate,
      notes: notes ?? this.notes,
      metadata: metadata ?? this.metadata,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  // Status helpers
  bool get isPending => status == 'pending';
  bool get isCompleted => status == 'completed';
  bool get isFailed => status == 'failed';
  bool get isRefunded => status == 'refunded' || status == 'partially_refunded';
  bool get canBeRefunded => status == 'completed';

  // Payment method helpers
  bool get isStripe => paymentMethod == 'stripe';
  bool get isCashOnDelivery => paymentMethod == 'cash_on_delivery';

  @override
  List<Object?> get props => [
        id,
        orderId,
        userId,
        amount,
        currency,
        paymentMethod,
        paymentGateway,
        transactionId,
        status,
        paymentDate,
        notes,
        metadata,
        createdAt,
        updatedAt,
      ];
}
