import '../csv_parser.dart';
import '../json_parser.dart';
import '../parser.dart';
import '../xml_parser.dart';

abstract class ParserFactory {
  Parser createParser(String path);
}

class XMLFactory extends ParserFactory {
  @override
  Parser createParser(String path) => XMLParser();
}

class JSONFactory extends ParserFactory {
  @override
  Parser createParser(String path) => JSONParser();
}

class CSVFactory extends ParserFactory {
  @override
  Parser createParser(String path) => CSVParser();
}
