import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_dashboard/state/project_state.dart';

class PlayPauseButton extends StatelessWidget {
  const PlayPauseButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final projectState = Provider.of<ProjectState>(context);

    return ClipRRect(
      borderRadius: BorderRadius.circular(80.0),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
        child: Container(
          width: 160,
          height: 160,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withOpacity(0.1),
          ),
          child: IconButton(
        icon: Icon(
          projectState.isPlaying ? Icons.pause : Icons.play_arrow,
          size: 96.0,
          color: const Color(0xFFEAE8F0),
        ),
        onPressed: () {
          projectState.togglePlayPause();
        },
      ),
    );
  }
}
