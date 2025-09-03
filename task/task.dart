enum MathField { algebra, geometry, calculus, probability, statistics, unknown }

enum Platform { web, mobile, desktop, backend, unknown }

enum Language { flutter, java, javascript, unknown }

enum DesignOutput { figma, invision, illustrator, photoshop, unknown }

abstract class Task {
  final String title;
  final String description;
  final DateTime createdAt;
  DateTime updatedAt;

  Task(this.title, this.description)
      : createdAt = DateTime.now(),
        updatedAt = DateTime.now();

  void printDetails();
}


