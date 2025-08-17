import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'pages/user_setup_page.dart';
import 'pages/home_page.dart';
import 'pages/plc_setup_page.dart';
import 'pages/equipment_type_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('userBox');

  final box = Hive.box('userBox');
  final isSetup = box.get('username') != null;

  runApp(ProjectGeneratorApp(isSetup: isSetup));
}

class ProjectGeneratorApp extends StatelessWidget {
  final bool isSetup;

  ProjectGeneratorApp({required this.isSetup});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Project Generator',
      theme: ThemeData(primarySwatch: Colors.indigo),
      initialRoute: isSetup ? '/home' : '/setup',
      routes: {
        '/setup': (context) => UserSetupPage(),
        '/home': (context) => HomePage(),
        '/equipment-types': (context) => EquipmentTypePage(),
      },
    );
  }
}
