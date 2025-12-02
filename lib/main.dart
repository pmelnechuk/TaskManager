import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_dashboard/screens/project_dashboard_screen.dart';
import 'package:flutter_dashboard/state/project_state.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ProjectState(),
      child: MaterialApp(
        title: 'Project Dashboard',
        theme: ThemeData.dark(),
        home: const ProjectDashboardScreen(),
      ),
    );
  }
}
