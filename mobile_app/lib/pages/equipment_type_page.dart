import 'package:flutter/material.dart';
import '../models/equipment_type.dart';
import '../models/io_data.dart';
import '../models/cable_template.dart';
import '../models/drawing_template.dart';
import '../services/equipment_type_api.dart';
import '../pages/widgets/io_data_table.dart';
import '../pages/widgets/cable_table.dart';
import '../pages/widgets/main_app_bar.dart';
import '../pages/widgets/drawing_template_table.dart';


class EquipmentTypePage extends StatefulWidget {
  @override
  _EquipmentTypePageState createState() => _EquipmentTypePageState();
}

class _EquipmentTypePageState extends State<EquipmentTypePage> {
  List<EquipmentType> types = [];
  EquipmentType? selectedType;

  @override
  void initState() {
    super.initState();
    _loadTypes();
  }

  void _loadTypes() async {
    try {
      final result = await EquipmentTypeApi.getEquipmentTypes();
      setState(() => types = result);
    } catch (e) {
      print("Failed to load types: $e");
    }
  }

  void _addNewType() async {
    final controller = TextEditingController();

    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('New Equipment Type'),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(labelText: 'Name'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
          TextButton(
            onPressed: () async {
              try {
                final newType = await EquipmentTypeApi.createEquipmentType(
                  name: controller.text,
                );
                setState(() {
                  types.add(newType);
                  selectedType = newType;
                });
                Navigator.pop(context);
              } catch (e) {
                print("Error creating equipment type: $e");
              }
            },
            child: Text('Create'),
          ),
        ],
      ),
    );
  }

  void _saveChanges() async {
    if (selectedType == null) return;

    try {
      final updated = await EquipmentTypeApi.updateEquipmentType(selectedType!);
      final index = types.indexWhere((t) => t.id == updated.id);
      setState(() {
        types[index] = updated;
        selectedType = updated;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Changes saved successfully")),
      );
    } catch (e) {
      print("Failed to save changes: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to save changes")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MainAppBar(title: 'Equipment Types'),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButton<EquipmentType>(
                    hint: Text('Select Equipment Type'),
                    value: selectedType,
                    isExpanded: true,
                    items: types.map((type) {
                      return DropdownMenuItem(
                        value: type,
                        child: Text(type.name),
                      );
                    }).toList(),
                    onChanged: (value) => setState(() => selectedType = value),
                  ),
                ),
                IconButton(onPressed: _addNewType, icon: Icon(Icons.add)),
                if (selectedType != null)
                  ElevatedButton.icon(
                    icon: Icon(Icons.save),
                    label: Text("Save Changes"),
                    onPressed: _saveChanges,
                  ),
              ],
            ),
          ),
          if (selectedType != null)
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: IODataTable(
                      ioPoints: selectedType!.ioPoints,
                      onAdd: () {
                        setState(() {
                          selectedType!.ioPoints.add(IOData(
                            id: -1,
                            description: '',
                            ioType: 'DI',
                            pointTag: '',
                          ));
                        });
                      },
                      onDelete: (i) {
                        setState(() => selectedType!.ioPoints.removeAt(i));
                      },
                      onDescriptionChanged: (i, val) {
                        setState(() => selectedType!.ioPoints[i].description = val);
                      },
                      onIOTypeChanged: (i, val) {
                        setState(() => selectedType!.ioPoints[i].ioType = val);
                      },
                      onPointTagChanged: (i, val) {
                        setState(() => selectedType!.ioPoints[i].pointTag = val);
                      },
                    ),
                  ),
                  Divider(),
                  Expanded(
                    child: CableTable(
                      cableTemplates: selectedType!.cableTemplates,
                      onAdd: () {
                        setState(() {
                          selectedType!.cableTemplates.add(CableTemplate(
                            id: -1,
                            cableNumber: '',
                            fromEquipment: '',
                            toEquipment: '',
                            cableSize: '',
                            cores: '',
                            material: '',
                            insulationClass: '',
                            sheath: '',
                            screen: '',
                            shield: '',
                          ));
                        });
                      },
                      onDelete: (i) {
                        setState(() => selectedType!.cableTemplates.removeAt(i));
                      },
                      onCableNumberChanged: (i, v) {
                        setState(() => selectedType!.cableTemplates[i].cableNumber = v);
                      },
                      onFromChanged: (i, v) {
                        setState(() => selectedType!.cableTemplates[i].fromEquipment = v);
                      },
                      onToChanged: (i, v) {
                        setState(() => selectedType!.cableTemplates[i].toEquipment = v);
                      },
                      onCableSizeChanged: (i, v) {
                        setState(() => selectedType!.cableTemplates[i].cableSize = v);
                      },
                      onCoresChanged: (i, v) {
                        setState(() => selectedType!.cableTemplates[i].cores = v);
                      },
                      onMaterialChanged: (i, v) {
                        setState(() => selectedType!.cableTemplates[i].material = v);
                      },
                      onInsulationClassChanged: (i, v) {
                        setState(() => selectedType!.cableTemplates[i].insulationClass = v);
                      },
                      onSheathChanged: (i, v) {
                        setState(() => selectedType!.cableTemplates[i].sheath = v);
                      },
                      onScreenChanged: (i, v) {
                        setState(() => selectedType!.cableTemplates[i].screen = v);
                      },
                      onShieldChanged: (i, v) {
                        setState(() => selectedType!.cableTemplates[i].shield = v);
                      },
                    ),
                  ),      
                  Divider(),
                  Expanded(
                    child: DrawingTemplateTable(
                      templates: selectedType!.drawingTemplates,
                      onAdd: () {
                        setState(() {
                          selectedType!.drawingTemplates.add(DrawingTemplate(
                            id: -1,
                            equipmentTypeId: selectedType!.id,
                            templateName: '',
                            description: '',
                          ));
                        });
                      },
                      onDelete: (i) {
                        setState(() => selectedType!.drawingTemplates.removeAt(i));
                      },
                      onTemplateNameChanged: (i, val) {
                        setState(() => selectedType!.drawingTemplates[i].templateName = val);
                      },
                      onDescriptionChanged: (i, val) {
                        setState(() => selectedType!.drawingTemplates[i].description = val);
                      },
                    ),
                  ),
                ],
              ),
            )
        ],
      ),
    );
  }
}
