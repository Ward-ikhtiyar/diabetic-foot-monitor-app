import 'dart:ui';

import 'package:flutter/material.dart';

enum MonitorState {
  safe,
  medium,
  danger;

  static MonitorState fromString(String name) {
    switch (name.toLowerCase()) {
      case 'safe':
        return MonitorState.safe;
      case 'medium':
        return MonitorState.medium;
      case 'danger':
        return MonitorState.danger;
      default:
        return MonitorState.safe;
    }
  }
}

extension MonitorStateX on MonitorState {
  Color get color {
    switch (this) {
      case MonitorState.safe:
        return Colors.green;
      case MonitorState.medium:
        return Colors.orange;
      case MonitorState.danger:
        return Colors.red;
    }
  }

  String get label {
    switch (this) {
      case MonitorState.safe:
        return "Safe";
      case MonitorState.medium:
        return "Medium";
      case MonitorState.danger:
        return "Danger";
    }
  }
}
