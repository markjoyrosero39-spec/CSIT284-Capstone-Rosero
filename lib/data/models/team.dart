import 'dart:ui';

class Team {
  final String id;
  final String name;
  final String shortName;
  final String color;

  const Team({
    required this.id,
    required this.name,
    required this.shortName,
    this.color = '0xFF0F6B5E',
  });

  Team copyWith({
    String? id,
    String? name,
    String? shortName,
    String? color,
  }) {
    return Team(
      id: id ?? this.id,
      name: name ?? this.name,
      shortName: shortName ?? this.shortName,
      color: color ?? this.color,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'shortName': shortName,
      'color': color,
    };
  }

  factory Team.fromJson(Map<String, dynamic> json) {
    return Team(
      id: json['id'] as String,
      name: json['name'] as String,
      shortName: json['shortName'] as String,
      color: json['color'] as String? ?? '0xFF0F6B5E',
    );
  }

  Color get colorValue {
    try {
      return Color(int.parse(color.replaceAll('0x', '0X'), radix: 16));
    } catch (_) {
      return const Color(0xFF0F6B5E);
    }
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Team && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'Team(id: $id, name: $name)';
}
