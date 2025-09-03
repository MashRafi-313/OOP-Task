import '../task/task.dart';
import 'database.dart';

class NoSQLDatabase implements Database {
  @override
  void save(List<Task> task) {
    print("Saving data to NoSQL database...");
  }
}