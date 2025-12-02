import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_dashboard/state/project_state.dart';

class ProjectInfo extends StatelessWidget {
  const ProjectInfo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final projectState = Provider.of<ProjectState>(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24.0, 0, 24.0, 48.0),
      child: Column(
        children: [
          Text(
            projectState.projectName,
            style: const TextStyle(
              fontSize: 28.0,
              fontWeight: FontWeight.bold,
              color: Color(0xFFEAE8F0),
              shadows: [Shadow(blurRadius: 4.0)],
            ),
          ),
          const SizedBox(height: 16.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                '${projectState.elapsedMinutes}m',
                style: const TextStyle(
                  fontSize: 56.0,
                  fontWeight: FontWeight.w300,
                  color: Color(0xFFEAE8F0),
                  shadows: [Shadow(blurRadius: 2.0)],
                ),
              ),
              Text(
                ' / 1h',
                style: TextStyle(
                  fontSize: 28.0,
                  color: const Color(0xFFEAE8F0).withOpacity(0.7),
                  shadows: const [Shadow(blurRadius: 2.0)],
                ),
              ),
            ],
          ),
          const SizedBox(height: 40.0),
          LinearProgressIndicator(
            value: projectState.progress,
            backgroundColor: Colors.white.withOpacity(0.2),
            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFD6C3F2)),
          ),
        ],
      ),
    );
  }
}
