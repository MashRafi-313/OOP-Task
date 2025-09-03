import 'task.dart';

class MathTask extends Task {
  final MathField field;

  MathTask(String title, String description, this.field)
      : super(title, description);

  @override
  void printDetails() {
    print('[Math Task] $title - Field: ${field.name}');
  }
}