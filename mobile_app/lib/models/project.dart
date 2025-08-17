import 'rack.dart';

class Project {
  final int id; // Use int to match backend DB
  final String name;
  List<Rack> racks;

  Project({
    required this.id,
    required this.name,
    List<Rack>? racks,
  }) : racks = racks ?? [];

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      id: json['id'],
      name: json['name'],
      racks: json['racks'] != null
          ? (json['racks'] as List<dynamic>)
              .map((rack) => Rack.fromJson(rack))
              .toList()
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'racks': racks.map((rack) => rack.toJson()).toList(),
    };
  }
}
