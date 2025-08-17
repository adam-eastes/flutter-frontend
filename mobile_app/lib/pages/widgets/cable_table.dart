import 'package:flutter/material.dart';
import '../../models/cable_template.dart';
import '../../constants/cable_standards.dart';

class CableTable extends StatelessWidget {
  final List<CableTemplate> cableTemplates;
  final VoidCallback onAdd;
  final Function(int) onDelete;
  final Function(int, String) onCableNumberChanged;
  final Function(int, String) onFromChanged;
  final Function(int, String) onToChanged;
  final Function(int, String) onCableSizeChanged;
  final Function(int, String) onCoresChanged;
  final Function(int, String) onMaterialChanged;
  final Function(int, String) onInsulationClassChanged;
  final Function(int, String) onSheathChanged;
  final Function(int, String) onScreenChanged;
  final Function(int, String) onShieldChanged;

  const CableTable({
    Key? key,
    required this.cableTemplates,
    required this.onAdd,
    required this.onDelete,
    required this.onCableNumberChanged,
    required this.onFromChanged,
    required this.onToChanged,
    required this.onCableSizeChanged,
    required this.onCoresChanged,
    required this.onMaterialChanged,
    required this.onInsulationClassChanged,
    required this.onSheathChanged,
    required this.onScreenChanged,
    required this.onShieldChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Cable Templates', style: Theme.of(context).textTheme.titleMedium),
            TextButton(
              onPressed: onAdd,
              child: Text('+ Add Cable'),
            ),
          ],
        ),
        Expanded(
          child: ListView.builder(
            itemCount: cableTemplates.length,
            itemBuilder: (_, i) {
              final cable = cableTemplates[i];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 4),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(children: [
                    // Profile dropdown
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<CableProfile>(
                            decoration: InputDecoration(labelText: 'Profile'),
                            items: cableProfiles
                                .map((profile) => DropdownMenuItem(
                                      value: profile,
                                      child: Text(profile.name),
                                    ))
                                .toList(),
                            onChanged: (profile) {
                              if (profile != null) {
                                // Use the first valid value for each field from the profile
                                onMaterialChanged(i, profile.validMaterials.isNotEmpty ? profile.validMaterials.first : '');
                                onInsulationClassChanged(i, profile.validInsulation.isNotEmpty ? profile.validInsulation.first : '');
                                onSheathChanged(i, profile.validSheaths.isNotEmpty ? profile.validSheaths.first : '');
                                onScreenChanged(i, profile.validScreens.isNotEmpty ? profile.validScreens.first : '');
                                // Optionally set voltage/temperature/type if you add those fields
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(child: _textField('Cable #', cable.cableNumber, (v) => onCableNumberChanged(i, v))),
                        Expanded(child: _textField('From', cable.fromEquipment, (v) => onFromChanged(i, v))),
                        Expanded(child: _textField('To', cable.toEquipment, (v) => onToChanged(i, v))),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () => onDelete(i),
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: cable.cableSize.isNotEmpty ? cable.cableSize : null,
                            decoration: InputDecoration(labelText: 'Size'),
                            items: CableStandards.sizes
                                .map((size) => DropdownMenuItem(value: size, child: Text(size)))
                                .toList(),
                            onChanged: (val) => onCableSizeChanged(i, val ?? ''),
                          ),
                        ),
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: cable.cores.isNotEmpty ? cable.cores : null,
                            decoration: InputDecoration(labelText: 'Cores'),
                            items: CableStandards.cores
                                .map((core) => DropdownMenuItem(value: core, child: Text(core)))
                                .toList(),
                            onChanged: (val) => onCoresChanged(i, val ?? ''),
                          ),
                        ),
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: cable.material.isNotEmpty ? cable.material : null,
                            decoration: InputDecoration(labelText: 'Material'),
                            items: CableStandards.materials
                                .map((mat) => DropdownMenuItem(value: mat, child: Text(mat)))
                                .toList(),
                            onChanged: (val) => onMaterialChanged(i, val ?? ''),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: cable.insulationClass.isNotEmpty ? cable.insulationClass : null,
                            decoration: InputDecoration(labelText: 'Insulation'),
                            items: CableStandards.insulationClasses
                                .map((ins) => DropdownMenuItem(value: ins, child: Text(ins)))
                                .toList(),
                            onChanged: (val) => onInsulationClassChanged(i, val ?? ''),
                          ),
                        ),
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: cable.sheath.isNotEmpty ? cable.sheath : null,
                            decoration: InputDecoration(labelText: 'Sheath'),
                            items: CableStandards.sheaths
                                .map((sheath) => DropdownMenuItem(value: sheath, child: Text(sheath)))
                                .toList(),
                            onChanged: (val) => onSheathChanged(i, val ?? ''),
                          ),
                        ),
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: cable.screen.isNotEmpty ? cable.screen : null,
                            decoration: InputDecoration(labelText: 'Screen'),
                            items: CableStandards.screens
                                .map((screen) => DropdownMenuItem(value: screen, child: Text(screen)))
                                .toList(),
                            onChanged: (val) => onScreenChanged(i, val ?? ''),
                          ),
                        ),
                        Expanded(
                          child: _textField('Shield', cable.shield, (v) => onShieldChanged(i, v)),
                        ),
                      ],
                    ),
                  ]),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _textField(String label, String value, Function(String) onChanged) {
    return TextFormField(
      initialValue: value,
      decoration: InputDecoration(labelText: label),
      onChanged: onChanged,
    );
  }
}