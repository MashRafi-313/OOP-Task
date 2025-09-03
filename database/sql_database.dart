
import '../task/task.dart';
import 'database.dart';

class SQLDatabase implements Database {
  @override
  void save(List<Task> task) {
    print("Saving data to SQL database...");
  }
}