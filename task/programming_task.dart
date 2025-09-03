
import 'task.dart';

class ProgrammingTask extends Task {
  final Platform platform;
  final Language language;

  ProgrammingTask(
      String title, String description, this.platform, this.language)
      : super(title, description);

  @override
  void printDetails() {
    print(
        '[Programming Task] $title - Platform: ${platform.name}, Language: ${language.name}');
  }
}

