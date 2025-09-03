import 'database/database.dart';
import 'database/sql_database.dart';
import 'parser/parser.dart';
import 'parser/parser_factory/parser_factory.dart';
import 'task/task.dart';
import 'task/task_factory/task_factory.dart';

void main() {
  String path = "payload.json";
  ParserFactory parserFactory = JSONFactory();
  Parser parser = parserFactory.createParser(path);
  final List<Map<String, dynamic>> parsedData = parser.parse(path);

  List<Task> task = [];
  for (final data in parsedData) {
    task.add(TaskFactory.createTask(data));
  }

  for (final task in task) {
    task.printDetails();
  }

  Database database = SQLDatabase();
  database.save(task);
}
