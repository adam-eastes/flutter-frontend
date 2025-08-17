class DrawingTemplate {
  int id;
  int equipmentTypeId;
  String templateName;
  String? description;

  DrawingTemplate({
    required this.id,
    required this.equipmentTypeId,
    required this.templateName,
    this.description,
  });

  factory DrawingTemplate.fromJson(Map<String, dynamic> json) {
    return DrawingTemplate(
      id: json['id'],
      equipmentTypeId: json['equipment_type_id'],
      templateName: json['template_name'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'equipment_type_id': equipmentTypeId,
      'template_name': templateName,
      'description': description,
    };
  }
}