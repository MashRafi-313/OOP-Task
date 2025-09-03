import 'task.dart';

class GraphicsDesignTask extends Task {
  final Platform platform;
  final DesignOutput output;

  GraphicsDesignTask(
      String title, String description, this.platform, this.output)
      : super(title, description);

  @override
  void printDetails() {
    print(
        '[Graphics Design Task] $title - Platform: ${platform.name}, Output: ${output.name}');
  }
}
