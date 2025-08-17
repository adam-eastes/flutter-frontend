import 'dart:convert';

import 'package:flutter/material.dart';
import '../models/project.dart';
import '../models/rack.dart';
import '../models/plc_slot.dart';
import '../services/api_service.dart';

class PlcSetupPage extends StatefulWidget {
  final Project project;
  final Rack rack;

  PlcSetupPage({required this.project, required this.rack});

  @override
  _PlcSetupPageState createState() => _PlcSetupPageState();
}

class _PlcSetupPageState extends State<PlcSetupPage> {
  List<PlcSlot> slots = [];

  @override
  void initState() {
    super.initState();
    slots = List.from(widget.rack.slots); // Clone existing slots
  }

  void _addSlot() {
    setState(() {
      final newSlot = PlcSlot(
        id: slots.length + 1,
        slotNumber: slots.length + 1,
        pointCount: 0,
        ioType: '',
        processTrain: '',
        fuseRef: '',
        supplyDrawingRef: '',
        schematicRef: '',
        templateRef: '',
        rackId: widget.rack.id,
      );
      slots.add(newSlot);
    });
  }

  void _editSlot(int index, PlcSlot slot) {
    final slotNumberController = TextEditingController(text: slot.slotNumber.toString());
    final pointCountController = TextEditingController(text: slot.pointCount.toString());
    final ioController = TextEditingController(text: slot.ioType);
    final trainController = TextEditingController(text: slot.processTrain);
    final fuseController = TextEditingController(text: slot.fuseRef);
    final supplyController = TextEditingController(text: slot.supplyDrawingRef);
    final schematicController = TextEditingController(text: slot.schematicRef);
    final templateController = TextEditingController(text: slot.templateRef);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 16,
          right: 16,
          top: 24,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Edit Slot ${index + 1}', style: Theme.of(context).textTheme.titleLarge),
              TextField(controller: slotNumberController, decoration: InputDecoration(labelText: 'Slot Number'), keyboardType: TextInputType.number),
              TextField(controller: pointCountController, decoration: InputDecoration(labelText: 'Point Count'), keyboardType: TextInputType.number),
              TextField(controller: ioController, decoration: InputDecoration(labelText: 'IO Type')),
              TextField(controller: trainController, decoration: InputDecoration(labelText: 'Process Train')),
              TextField(controller: fuseController, decoration: InputDecoration(labelText: '24VDC Fuse Ref')),
              TextField(controller: supplyController, decoration: InputDecoration(labelText: '24VDC Supply Drawing Ref')),
              TextField(controller: schematicController, decoration: InputDecoration(labelText: 'IO Card Schematic Ref')),
              TextField(controller: templateController, decoration: InputDecoration(labelText: 'Drawing Template Ref')),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    slots[index] = PlcSlot(
                      id: slot.id,
                      slotNumber: int.tryParse(slotNumberController.text) ?? slot.slotNumber,
                      pointCount: int.tryParse(pointCountController.text) ?? 0,
                      ioType: ioController.text,
                      processTrain: trainController.text,
                      fuseRef: fuseController.text,
                      supplyDrawingRef: supplyController.text,
                      schematicRef: schematicController.text,
                      templateRef: templateController.text,
                      rackId: widget.rack.id,
                    );
                  });
                  Navigator.pop(context);
                },
                child: Text('Save'),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  void _saveAndExit() async {
    try {
      for (final slot in slots) {
        await ApiService.createSlot(slot, widget.rack.id);
      }
      widget.rack.slots = List.from(slots); // Update local state
      Navigator.pop(context, widget.rack);  // Return to previous page
    } catch (e) {
      print("❌ Failed to save slots: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error saving slots')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('PLC Rack Setup'),
        actions: [
          IconButton(
            icon: Icon(Icons.check),
            onPressed: _saveAndExit,
            tooltip: 'Save and Return',
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'projects') {
                Navigator.pushReplacementNamed(context, '/projects');
              } else if (value == 'equipment') {
                Navigator.pushReplacementNamed(context, '/equipment-types');
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(value: 'projects', child: Text('Project Selection')),
              PopupMenuItem(value: 'equipment', child: Text('Equipment Types')),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Project: ${widget.project.name}', style: Theme.of(context).textTheme.titleMedium),
            Text('Rack: ${widget.rack.description}', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 20),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ...slots.asMap().entries.map((entry) {
                    int index = entry.key;
                    PlcSlot slot = entry.value;

                    return GestureDetector(
                      onTap: () => _editSlot(index, slot),
                      child: Card(
                        elevation: 2,
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        child: Container(
                          width: 100,
                          height: 120,
                          padding: const EdgeInsets.all(8),
                          child: Center(
                            child: Text('Slot ${slot.slotNumber}', textAlign: TextAlign.center),
                          ),
                        ),
                      ),
                    );
                  }),
                  Card(
                    color: Colors.grey.shade200,
                    child: InkWell(
                      onTap: _addSlot,
                      child: Container(
                        width: 100,
                        height: 120,
                        child: Center(
                          child: Icon(Icons.add, size: 36, color: Colors.indigo),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
