import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/equipment_type.dart';
import '../models/io_data.dart';
import '../models/cable_template.dart';
import '../models/drawing_template.dart';

class EquipmentTypeApi {
  static const String baseUrl = 'http://192.168.1.200:8000';

  static Future<List<EquipmentType>> getEquipmentTypes() async {
    final response = await http.get(Uri.parse('$baseUrl/equipment-types/'));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => EquipmentType.fromJson(json)).toList();
    } else {
      throw Exception('Failed to fetch equipment types');
    }
  }

  static Future<EquipmentType> createEquipmentType({
    required String name,
    List<IOData> ioPoints = const [],
    List<CableTemplate> cableTemplates = const [],
    List<DrawingTemplate> drawingTemplates = const [],
  }) async {
    final body = jsonEncode({
      'name': name,
      'io_points': ioPoints.map((e) => e.toJson()).toList(),
      'cable_templates': cableTemplates.map((e) => e.toJson()).toList(),
      'drawing_templates': drawingTemplates.map((e) => e.toJson()).toList(),
    });

    final response = await http.post(
      Uri.parse('$baseUrl/equipment-types/'),
      headers: {'Content-Type': 'application/json'},
      body: body,
    );

    if (response.statusCode == 200) {
      return EquipmentType.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to create equipment type');
    }
  }

  static Future<EquipmentType> updateEquipmentType(EquipmentType equipmentType) async {
    final url = Uri.parse('$baseUrl/equipment-types/${equipmentType.id}');
    final body = jsonEncode({
      'name': equipmentType.name,
      'io_points': equipmentType.ioPoints.map((e) => e.toJson()).toList(),
      'cable_templates': equipmentType.cableTemplates.map((e) => e.toJson()).toList(),
      'drawing_templates': equipmentType.drawingTemplates.map((e) => e.toJson()).toList(),
    });

    final response = await http.put(
      url,
      headers: {'Content-Type': 'application/json'},
      body: body,
    );

    if (response.statusCode == 200) {
      return EquipmentType.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to update equipment type');
    }
  }
}