import 'package:flutter/material.dart';
import '../../models/io_data.dart';

class IODataTable extends StatelessWidget {
  final List<IOData> ioPoints;
  final VoidCallback onAdd;
  final Function(int) onDelete;
  final Function(int, String) onDescriptionChanged;
  final Function(int, String) onIOTypeChanged;
  final Function(int, String) onPointTagChanged;

  const IODataTable({
    Key? key,
    required this.ioPoints,
    required this.onAdd,
    required this.onDelete,
    required this.onDescriptionChanged,
    required this.onIOTypeChanged,
    required this.onPointTagChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('IO Points', style: Theme.of(context).textTheme.titleMedium),
            TextButton(
              onPressed: onAdd,
              child: Text('+ Add IO'),
            ),
          ],
        ),
        Expanded(
          child: ListView.builder(
            itemCount: ioPoints.length,
            itemBuilder: (_, i) {
              final io = ioPoints[i];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 0),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: TextFormField(
                          initialValue: io.description,
                          decoration: InputDecoration(labelText: 'Description'),
                          onChanged: (val) => onDescriptionChanged(i, val),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: DropdownButtonFormField<String>(
                          value: io.ioType,
                          decoration: InputDecoration(labelText: 'IO Type'),
                          items: ['DI', 'DO', 'AI', 'AO'].map((type) {
                            return DropdownMenuItem(value: type, child: Text(type));
                          }).toList(),
                          onChanged: (val) => onIOTypeChanged(i, val ?? 'DI'),
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: TextFormField(
                          initialValue: io.pointTag,
                          decoration: InputDecoration(labelText: 'Point Tag'),
                          onChanged: (val) => onPointTagChanged(i, val),
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () => onDelete(i),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}