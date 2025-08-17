import 'package:flutter/material.dart';

class MainAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const MainAppBar({
    Key? key,
    required this.title,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      actions: [
        PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'projects') {
              Navigator.pushReplacementNamed(context, '/projects');
            } else if (value == 'equipment') {
              Navigator.pushReplacementNamed(context, '/equipment-types');
            }
            // Add more routes as needed
          },
          itemBuilder: (context) => [
            PopupMenuItem(value: 'projects', child: Text('Project Selection')),
            PopupMenuItem(value: 'equipment', child: Text('Equipment Types')),
          ],
        ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}