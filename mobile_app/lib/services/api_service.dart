import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hive/hive.dart';
import '../models/project.dart';
import '../models/rack.dart';
import '../models/plc_slot.dart';
import '../models/equipment_type.dart';
import '../models/io_data.dart';
import '../models/cable_template.dart';

class ApiService {
  static const String baseUrl = 'http://192.168.1.200:8000';

  static Future<List<Project>> fetchProjects() async {
    final box = Hive.box('userBox');
    final userId = box.get('user_id');

    final response = await http.get(Uri.parse('$baseUrl/projects/?user_id=$userId'));

    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((p) => Project.fromJson(p)).toList();
    } else {
      throw Exception('Failed to load projects');
    }
  }

  static Future<List<Rack>> fetchRacksByProject(int projectId) async {
    final response = await http.get(Uri.parse('$baseUrl/racks/by_project/$projectId'));
    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((r) => Rack.fromJson(r)).toList();
    } else {
      throw Exception('Failed to load racks');
    }
  }
  static Future<Project> createProject(String name) async {
    final box = Hive.box('userBox');
    final userId = box.get('user_id');
    final response = await http.post(
      Uri.parse('$baseUrl/projects/'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'name': name,
        'user_id': userId, // Ensure user_id is included
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = json.decode(response.body);
      return Project.fromJson(data);
    } else {
      throw Exception('Failed to create project');
    }
  }
  static Future<List<Rack>> getRacksByProject(int projectId) async {
    final response = await http.get(Uri.parse('$baseUrl/racks/by_project/$projectId'));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((rackJson) => Rack.fromJson(rackJson)).toList();
    } else {
      throw Exception('Failed to load racks');
    }
  }
  static Future<Rack> createRack({
    required int projectId,
    required String description,
    required String plantLocation,
    required String panelId,
    required String arrangementDrawing,
    required String supplyDrawing,
    required String fuseReference,
    required String networkDrawing,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/racks/'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'project_id': projectId,
        'description': description,
        'plant_location': plantLocation,
        'panel_id': panelId,
        'arrangement_drawing': arrangementDrawing,
        'supply_drawing': supplyDrawing,
        'fuse_reference': fuseReference,
        'network_drawing': networkDrawing,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return Rack.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to create rack');
    }
  }
  static Future<void> createSlot(PlcSlot slot, int rackId) async {
    final response = await http.post(
      Uri.parse('$baseUrl/slots/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "rack_id": rackId,
        "slot_number": slot.slotNumber,
        "point_count": slot.pointCount,
        "io_type": slot.ioType,
        "process_train": slot.processTrain,
        "fuse_ref": slot.fuseRef,
        "supply_drawing_ref": slot.supplyDrawingRef,
        "schematic_ref": slot.schematicRef,
        "template_ref": slot.templateRef,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to save slot");
    }
  }
}
