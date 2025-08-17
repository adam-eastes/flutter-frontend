class CableTemplate {
  int id;
  String cableNumber;
  String fromEquipment;
  String toEquipment;
  String cableSize;
  String cores;
  String material;
  String insulationClass;
  String sheath;
  String screen;
  String shield;

  CableTemplate({
    required this.id,
    required this.cableNumber,
    required this.fromEquipment,
    required this.toEquipment,
    required this.cableSize,
    required this.cores,
    required this.material,
    required this.insulationClass,
    required this.sheath,
    required this.screen,
    required this.shield,
  });

  factory CableTemplate.fromJson(Map<String, dynamic> json) => CableTemplate(
        id: json['id'],
        cableNumber: json['cable_number'],
        fromEquipment: json['from_equipment'],
        toEquipment: json['to_equipment'],
        cableSize: json['cable_size'],
        cores: json['cores'],
        material: json['material'],
        insulationClass: json['insulation'],
        sheath: json['sheath'],
        screen: json['screen'],
        shield: json['shield'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'cable_number': cableNumber,
        'from_equipment': fromEquipment,
        'to_equipment': toEquipment,
        'cable_size': cableSize,
        'cores': cores,
        'material': material,
        'insulation': insulationClass,
        'sheath': sheath,
        'screen': screen,
        'shield': shield,
      };
}