import 'package:flutter/material.dart';
import 'package:flutter_dashboard/widgets/background.dart';
import 'package:flutter_dashboard/widgets/header.dart';
import 'package:flutter_dashboard/widgets/play_pause_button.dart';
import 'package:flutter_dashboard/widgets/project_info.dart';

class ProjectDashboardScreen extends StatelessWidget {
  const ProjectDashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Stack(
        children: [
          Background(),
          SafeArea(
            child: Column(
              children: [
                Header(),
                Expanded(
                  child: Center(
                    child: PlayPauseButton(),
                  ),
                ),
                ProjectInfo(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
