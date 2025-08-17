import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../pages/plc_setup_page.dart';
import '../models/project.dart';
import '../models/rack.dart';
import '../services/api_service.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Project> projects = [];
  Project? selectedProject;

  final _projectNameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();
  final _panelIdController = TextEditingController();
  final _gaDrawingController = TextEditingController();
  final _supplyRefController = TextEditingController();
  final _fuseRefController = TextEditingController();
  final _networkDrawingController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadProjects(); // 🔁 Automatically loads projects from API on start
  }

  void _loadProjects() async {
    try {
      final fetchedProjects = await ApiService.fetchProjects();
      setState(() {
        projects = fetchedProjects;
      });
    } catch (e) {
      print('Error loading projects: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load projects')),
      );
    }
  }
  void _addProject() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Create New Project'),
        content: TextField(
          controller: _projectNameController,
          decoration: InputDecoration(labelText: 'Project Name'),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              final name = _projectNameController.text.trim();
              if (name.isNotEmpty) {
                try {
                  final newProject = await ApiService.createProject(name);
                  setState(() {
                    projects.add(newProject);
                    selectedProject = newProject;
                  });
                  _projectNameController.clear();
                  Navigator.pop(context);
                } catch (e) {
                  print('Failed to create project: $e');
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Failed to create project')),
                  );
                }
              }
            },
            child: Text('Create'),
          ),
        ],
      ),
    );
  }

  void _goToRackSetup() {
    if (selectedProject == null || selectedProject!.racks.isEmpty) return;

    final latestRack = selectedProject!.racks.last;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PlcSetupPage(
          project: selectedProject!,
          rack: latestRack,
        ),
      ),
    );
  }
  void _showAddRackDialog() {
    if (selectedProject == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please select or create a project first.')),
      );
      return;
    }
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        scrollable: true,
        title: Text('Create New Rack'),
        content: Column(
          children: [
            TextField(controller: _descriptionController, decoration: InputDecoration(labelText: 'Description')),
            TextField(controller: _locationController, decoration: InputDecoration(labelText: 'Plant Location')),
            TextField(controller: _panelIdController, decoration: InputDecoration(labelText: 'Panel ID')),
            TextField(controller: _gaDrawingController, decoration: InputDecoration(labelText: 'GA Drawing Number')),
            TextField(controller: _supplyRefController, decoration: InputDecoration(labelText: '24VDC Ref Drawing')),
            TextField(controller: _fuseRefController, decoration: InputDecoration(labelText: '24VDC Fuse Ref')),
            TextField(controller: _networkDrawingController, decoration: InputDecoration(labelText: 'Network Drawing Ref')),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () async {
              try {
                final newRack = await ApiService.createRack(
                  projectId: selectedProject!.id,
                  description: _descriptionController.text,
                  plantLocation: _locationController.text,
                  panelId: _panelIdController.text,
                  arrangementDrawing: _gaDrawingController.text,
                  supplyDrawing: _supplyRefController.text,
                  fuseReference: _fuseRefController.text,
                  networkDrawing: _networkDrawingController.text,
                );

                setState(() {
                  selectedProject!.racks.add(newRack);
                });

                // Clear controllers
                _descriptionController.clear();
                _locationController.clear();
                _panelIdController.clear();
                _gaDrawingController.clear();
                _supplyRefController.clear();
                _fuseRefController.clear();
                _networkDrawingController.clear();

                Navigator.pop(context);

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PlcSetupPage(
                      project: selectedProject!,
                      rack: newRack,
                    ),
                  ),
                );
              } catch (e) {
                print('Failed to create rack: $e');
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Failed to create rack')),
                );
              }
            },
            child: Text('Create'),
          ),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Select Project'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: DropdownButton<Project>(
                    isExpanded: true,
                    value: selectedProject,
                    hint: Text('Select a project'),
                    items: projects.map((p) {
                      return DropdownMenuItem<Project>(
                        value: p,
                        child: Text(p.name),
                      );
                    }).toList(),
                    onChanged: (value) async {
                      if (value != null) {
                        final racks = await ApiService.getRacksByProject(value.id);

                        setState(() {
                          final matchedProject = projects.firstWhere((p) => p.id == value.id);
                          matchedProject.racks = racks;
                          selectedProject = matchedProject;
                        });
                      }
                    },
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton.icon(
                  onPressed: _addProject,
                  icon: Icon(Icons.add),
                  label: Text('New'),
                ),
              ],
            ),
            const SizedBox(height: 30),

            if (selectedProject != null) ...[
              Text('Racks:', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  itemCount: selectedProject!.racks.length,
                  itemBuilder: (context, index) {
                    final rack = selectedProject!.racks[index];
                    return Card(
                      child: ListTile(
                        title: Text(rack.description ?? ''),
                        subtitle: Text('Panel: ${rack.panelId} — Location: ${rack.plantLocation}'),
                        trailing: Icon(Icons.chevron_right),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PlcSetupPage(
                                project: selectedProject!,
                                rack: rack,
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ] else ...[
              Text('Select a project to view its racks.'),
            ],

            const SizedBox(height: 20),
            if (selectedProject != null)
              ElevatedButton.icon(
                onPressed: _showAddRackDialog,
                icon: Icon(Icons.add),
                label: Text('Add Rack'),
              ),
          ],
        ),
      ),      
    );
  }
}
