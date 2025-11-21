class FavoriteEntity {
  final int id;
  final int userId;
  final int favoritableId;
  final String favoritableType;
  final Map<String, dynamic>? favoritable;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const FavoriteEntity({
    required this.id,
    required this.userId,
    required this.favoritableId,
    required this.favoritableType,
    this.favoritable,
    this.createdAt,
    this.updatedAt,
  });

  factory FavoriteEntity.fromJson(Map<String, dynamic> json) {
    return FavoriteEntity(
      id: json['id'] as int,
      userId: json['user_id'] as int,
      favoritableId: json['favoritable_id'] as int,
      favoritableType: json['favoritable_type'] as String,
      favoritable: json['favoritable'] as Map<String, dynamic>?,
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
      'favoritable_id': favoritableId,
      'favoritable_type': favoritableType,
      'favoritable': favoritable,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  FavoriteEntity copyWith({
    int? id,
    int? userId,
    int? favoritableId,
    String? favoritableType,
    Map<String, dynamic>? favoritable,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return FavoriteEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      favoritableId: favoritableId ?? this.favoritableId,
      favoritableType: favoritableType ?? this.favoritableType,
      favoritable: favoritable ?? this.favoritable,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FavoriteEntity &&
        other.id == id &&
        other.userId == userId &&
        other.favoritableId == favoritableId &&
        other.favoritableType == favoritableType;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        userId.hashCode ^
        favoritableId.hashCode ^
        favoritableType.hashCode;
  }
}
