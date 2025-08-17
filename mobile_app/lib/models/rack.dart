import 'plc_slot.dart';

class Rack {
  final int id; // Change to int to match backend DB
  final int projectId;
  final String? description;
  final String? plantLocation;
  final String? panelId;
  final String? arrangementDrawing;
  final String? supplyDrawing;
  final String? fuseReference;
  final String? networkDrawing;
  List<PlcSlot> slots;

  Rack({
    required this.id,
    required this.projectId,
    this.description,
    this.plantLocation,
    this.panelId,
    this.arrangementDrawing,
    this.supplyDrawing,
    this.fuseReference,
    this.networkDrawing,
    this.slots = const [],
  });

  factory Rack.fromJson(Map<String, dynamic> json) {
    return Rack(
      id: json['id'],
      projectId: json['project_id'],
      description: json['description'],
      plantLocation: json['plant_location'],
      panelId: json['panel_id'],
      arrangementDrawing: json['arrangement_drawing'],
      supplyDrawing: json['supply_drawing'],
      fuseReference: json['fuse_reference'],
      networkDrawing: json['network_drawing'],
      slots: (json['slots'] as List<dynamic>)
          .map((slot) => PlcSlot.fromJson(slot))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'project_id': projectId,
      'description': description,
      'plant_location': plantLocation,
      'panel_id': panelId,
      'arrangement_drawing': arrangementDrawing,
      'supply_drawing': supplyDrawing,
      'fuse_reference': fuseReference,
      'network_drawing': networkDrawing,
      'slots': slots.map((slot) => slot.toJson()).toList(),
    };
  }
}
