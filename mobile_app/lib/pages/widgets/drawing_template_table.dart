import 'package:flutter/material.dart';
import '../../models/drawing_template.dart';

class DrawingTemplateTable extends StatelessWidget {
  final List<DrawingTemplate> templates;
  final VoidCallback onAdd;
  final Function(int) onDelete;
  final Function(int, String) onTemplateNameChanged;
  final Function(int, String?) onDescriptionChanged;

  const DrawingTemplateTable({
    Key? key,
    required this.templates,
    required this.onAdd,
    required this.onDelete,
    required this.onTemplateNameChanged,
    required this.onDescriptionChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Drawing Templates', style: Theme.of(context).textTheme.titleMedium),
            TextButton(
              onPressed: onAdd,
              child: Text('+ Add Template'),
            ),
          ],
        ),
        Expanded(
          child: ListView.builder(
            itemCount: templates.length,
            itemBuilder: (_, i) {
              final template = templates[i];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 0),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: TextFormField(
                          initialValue: template.templateName,
                          decoration: InputDecoration(labelText: 'Template Name'),
                          onChanged: (val) => onTemplateNameChanged(i, val),
                        ),
                      ),
                      Expanded(
                        flex: 4,
                        child: TextFormField(
                          initialValue: template.description ?? '',
                          decoration: InputDecoration(labelText: 'Description'),
                          onChanged: (val) => onDescriptionChanged(i, val),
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