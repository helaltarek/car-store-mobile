import 'package:equatable/equatable.dart';

class OrderEntity extends Equatable {
  final int id;
  final int userId;
  final String orderNumber;
  final String status;
  final double totalAmount;
  final double subtotal;
  final double taxAmount;
  final double shippingAmount;
  final double discountAmount;
  final String? shippingAddress;
  final String? billingAddress;
  final String? paymentMethod;
  final String? paymentStatus;
  final String? notes;
  final DateTime? orderedAt;
  final DateTime? shippedAt;
  final DateTime? deliveredAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const OrderEntity({
    required this.id,
    required this.userId,
    required this.orderNumber,
    required this.status,
    required this.totalAmount,
    required this.subtotal,
    required this.taxAmount,
    required this.shippingAmount,
    required this.discountAmount,
    this.shippingAddress,
    this.billingAddress,
    this.paymentMethod,
    this.paymentStatus,
    this.notes,
    this.orderedAt,
    this.shippedAt,
    this.deliveredAt,
    this.createdAt,
    this.updatedAt,
  });

  factory OrderEntity.fromJson(Map<String, dynamic> json) {
    return OrderEntity(
      id: json['id'] as int,
      userId: json['user_id'] as int,
      orderNumber: json['order_number'] as String,
      status: json['status'] as String,
      totalAmount: double.parse(json['total_amount'].toString()),
      subtotal: double.parse(json['subtotal'].toString()),
      taxAmount: double.parse(json['tax_amount'].toString()),
      shippingAmount: double.parse(json['shipping_amount'].toString()),
      discountAmount: double.parse(json['discount_amount'].toString()),
      shippingAddress: json['shipping_address'] as String?,
      billingAddress: json['billing_address'] as String?,
      paymentMethod: json['payment_method'] as String?,
      paymentStatus: json['payment_status'] as String?,
      notes: json['notes'] as String?,
      orderedAt: json['ordered_at'] != null
          ? DateTime.parse(json['ordered_at'] as String)
          : null,
      shippedAt: json['shipped_at'] != null
          ? DateTime.parse(json['shipped_at'] as String)
          : null,
      deliveredAt: json['delivered_at'] != null
          ? DateTime.parse(json['delivered_at'] as String)
          : null,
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
      'user_id': userId,
      'order_number': orderNumber,
      'status': status,
      'total_amount': totalAmount,
      'subtotal': subtotal,
      'tax_amount': taxAmount,
      'shipping_amount': shippingAmount,
      'discount_amount': discountAmount,
      'shipping_address': shippingAddress,
      'billing_address': billingAddress,
      'payment_method': paymentMethod,
      'payment_status': paymentStatus,
      'notes': notes,
      'ordered_at': orderedAt?.toIso8601String(),
      'shipped_at': shippedAt?.toIso8601String(),
      'delivered_at': deliveredAt?.toIso8601String(),
    };
  }

  OrderEntity copyWith({
    int? id,
    int? userId,
    String? orderNumber,
    String? status,
    double? totalAmount,
    double? subtotal,
    double? taxAmount,
    double? shippingAmount,
    double? discountAmount,
    String? shippingAddress,
    String? billingAddress,
    String? paymentMethod,
    String? paymentStatus,
    String? notes,
    DateTime? orderedAt,
    DateTime? shippedAt,
    DateTime? deliveredAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return OrderEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      orderNumber: orderNumber ?? this.orderNumber,
      status: status ?? this.status,
      totalAmount: totalAmount ?? this.totalAmount,
      subtotal: subtotal ?? this.subtotal,
      taxAmount: taxAmount ?? this.taxAmount,
      shippingAmount: shippingAmount ?? this.shippingAmount,
      discountAmount: discountAmount ?? this.discountAmount,
      shippingAddress: shippingAddress ?? this.shippingAddress,
      billingAddress: billingAddress ?? this.billingAddress,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      notes: notes ?? this.notes,
      orderedAt: orderedAt ?? this.orderedAt,
      shippedAt: shippedAt ?? this.shippedAt,
      deliveredAt: deliveredAt ?? this.deliveredAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  // Status helpers
  bool get isPending => status == 'pending';
  bool get isProcessing => status == 'processing';
  bool get isShipped => status == 'shipped';
  bool get isDelivered => status == 'delivered';
  bool get isCancelled => status == 'cancelled';
  bool get isRefunded => status == 'refunded';

  bool get canBeCancelled => ['pending', 'processing'].contains(status);
  bool get canBeShipped => status == 'processing';
  bool get canBeDelivered => status == 'shipped';

  @override
  List<Object?> get props => [
        id,
        userId,
        orderNumber,
        status,
        totalAmount,
        subtotal,
        taxAmount,
        shippingAmount,
        discountAmount,
        shippingAddress,
        billingAddress,
        paymentMethod,
        paymentStatus,
        notes,
        orderedAt,
        shippedAt,
        deliveredAt,
        createdAt,
        updatedAt,
      ];
}
