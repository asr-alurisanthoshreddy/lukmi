class Interest {
  final String id;
  final String name;
  final String category;
  final bool isGlobal;
  final bool isCustom;

  const Interest({
    required this.id,
    required this.name,
    this.category = 'General',
    this.isGlobal = true,
    this.isCustom = false,
  });

  factory Interest.fromJson(Map<String, dynamic> json) {
    return Interest(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      category: json['category'] ?? 'General',
      isGlobal: json['is_global'] ?? true,
      isCustom: json['is_custom'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'is_global': isGlobal,
      'is_custom': isCustom,
    };
  }

  Interest copyWith({
    String? id,
    String? name,
    String? category,
    bool? isGlobal,
    bool? isCustom,
  }) {
    return Interest(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      isGlobal: isGlobal ?? this.isGlobal,
      isCustom: isCustom ?? this.isCustom,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Interest &&
          runtimeType == other.runtimeType &&
          (id == other.id || name.toLowerCase() == other.name.toLowerCase());

  @override
  int get hashCode => id.hashCode ^ name.toLowerCase().hashCode;
}
