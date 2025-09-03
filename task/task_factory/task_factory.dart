import '../graphics_design_task.dart';

import '../math_task.dart';
import '../programming_task.dart';
import '../task.dart';

class TaskFactory {
  static Task createTask(Map<String, dynamic> data) {
    final String? taskType = data['type'];
    final String type = taskType?.toLowerCase() ?? '';

    switch (type) {
      case 'mathematics':
        return MathTask(
          data['titile'] ?? '',
          data['description'] ?? '',
          _mapMathField(data['field']),
        );

      case 'programming':
        return ProgrammingTask(
          data['titile'] ?? '',
          data['description'] ?? '',
          _mapPlatform(data['plaforms']),
          _mapLanguage(data['language']),
        );

      case 'graphics_design':
        return
          GraphicsDesignTask(
            data['titile'] ?? '',
            data['description'] ?? '',
            _mapPlatform(data['plaforms']),
            _mapDesignOutput(data['output']),
          );

      default:
        throw Exception('Unknown task type: $taskType');
    }
  }

  static MathField _mapMathField(String? field) {
    switch (field?.toLowerCase()) {
      case 'algebra':
        return MathField.algebra;
      case 'geometry':
        return MathField.geometry;
      case 'calculus':
        return MathField.calculus;
      case 'probability':
        return MathField.probability;
      case 'statistics':
        return MathField.statistics;
      default:
        return MathField.unknown;
    }
  }

  static Platform _mapPlatform(String? platform) {
    switch (platform?.toLowerCase()) {
      case 'web':
        return Platform.web;
      case 'mobile':
        return Platform.mobile;
      case 'desktop':
        return Platform.desktop;
      case 'backend':
        return Platform.backend;
      default:
        return Platform.unknown;
    }
  }

  static Language _mapLanguage(String? lang) {
    switch (lang?.toLowerCase()) {
      case 'flutter':
        return Language.flutter;
      case 'java':
        return Language.java;
      case 'javascript':
        return Language.javascript;
      default:
        return Language.unknown;
    }
  }

  static DesignOutput _mapDesignOutput(String? output) {
    switch (output?.toLowerCase()) {
      case 'figma':
        return DesignOutput.figma;
      case 'invision':
        return DesignOutput.invision;
      case 'adobe illustrator':
        return DesignOutput.illustrator;
      case 'photoshop':
        return DesignOutput.photoshop;
      default:
        return DesignOutput.unknown;
    }
  }
}
