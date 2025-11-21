import 'package:equatable/equatable.dart';

class ReviewEntity extends Equatable {
  final int id;
  final int userId;
  final int productId;
  final double rating;
  final String comment;
  final String? userName;
  final String? userAvatar;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ReviewEntity({
    required this.id,
    required this.userId,
    required this.productId,
    required this.rating,
    required this.comment,
    this.userName,
    this.userAvatar,
    this.createdAt,
    this.updatedAt,
  });

  factory ReviewEntity.fromJson(Map<String, dynamic> json) {
    return ReviewEntity(
      id: json['id'] as int,
      userId: json['user_id'] as int,
      productId: json['product_id'] as int,
      rating: double.parse(json['rating'].toString()),
      comment: json['comment'] as String,
      userName: json['user']?['name'] as String?,
      userAvatar: json['user']?['avatar'] as String?,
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
      'product_id': productId,
      'rating': rating,
      'comment': comment,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  ReviewEntity copyWith({
    int? id,
    int? userId,
    int? productId,
    double? rating,
    String? comment,
    String? userName,
    String? userAvatar,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ReviewEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      productId: productId ?? this.productId,
      rating: rating ?? this.rating,
      comment: comment ?? this.comment,
      userName: userName ?? this.userName,
      userAvatar: userAvatar ?? this.userAvatar,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        userId,
        productId,
        rating,
        comment,
        userName,
        userAvatar,
        createdAt,
        updatedAt,
      ];
}
