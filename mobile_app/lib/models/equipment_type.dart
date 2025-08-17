import 'io_data.dart';
import 'cable_template.dart';
import 'drawing_template.dart';

class EquipmentType {
  int id;
  String name;
  List<IOData> ioPoints;
  List<CableTemplate> cableTemplates;
  List<DrawingTemplate> drawingTemplates;

  EquipmentType({
    required this.id,
    required this.name,
    required this.ioPoints,
    required this.cableTemplates,
    required this.drawingTemplates,
  });

  factory EquipmentType.fromJson(Map<String, dynamic> json) => EquipmentType(
        id: json['id'],
        name: json['name'],
        ioPoints: (json['io_points'] as List<dynamic>)
            .map((e) => IOData.fromJson(e))
            .toList(),
        cableTemplates: (json['cable_templates'] as List<dynamic>)
            .map((e) => CableTemplate.fromJson(e))
            .toList(),
        drawingTemplates: (json['drawing_templates'] as List<dynamic>?)
                ?.map((e) => DrawingTemplate.fromJson(e))
                .toList() ??
            [],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'io_points': ioPoints.map((e) => e.toJson()).toList(),
        'cable_templates': cableTemplates.map((e) => e.toJson()).toList(),
        'drawing_templates': drawingTemplates.map((e) => e.toJson()).toList(),
      };
}