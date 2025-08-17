class PlcSlot {
  final int id;
  final int slotNumber;
  final int pointCount;
  final String ioType;
  final String processTrain;
  final String fuseRef;
  final String supplyDrawingRef;
  final String schematicRef;
  final String templateRef;
  final int rackId;

  PlcSlot({
    required this.id,
    required this.slotNumber,
    required this.pointCount,
    required this.ioType,
    required this.processTrain,
    required this.fuseRef,
    required this.supplyDrawingRef,
    required this.schematicRef,
    required this.templateRef,
    required this.rackId,
  });

  factory PlcSlot.fromJson(Map<String, dynamic> json) {
    return PlcSlot(
      id: json['id'],
      slotNumber: json['slot_number'],
      pointCount: json['point_count'],
      ioType: json['io_type'],
      processTrain: json['process_train'],
      fuseRef: json['fuse_ref'],
      supplyDrawingRef: json['supply_drawing_ref'],
      schematicRef: json['schematic_ref'],
      templateRef: json['template_ref'],
      rackId: json['rack_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'slot_number': slotNumber,
      'point_count': pointCount,
      'io_type': ioType,
      'process_train': processTrain,
      'fuse_ref': fuseRef,
      'supply_drawing_ref': supplyDrawingRef,
      'schematic_ref': schematicRef,
      'template_ref': templateRef,
      'rack_id': rackId,
    };
  }
}
