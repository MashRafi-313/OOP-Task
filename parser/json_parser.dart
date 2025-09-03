import 'parser.dart';

class JSONParser implements Parser {
  @override
  List<Map<String, dynamic>> parse(String path) {
    print("Parsing XML data into map loading...");

    return [
      {
        "titile": "Sample Programming task",
        "description": "Create E-Commerce client",
        "plaforms": "WEB",
        "language": "JavaScript",
        "type": "Programming"
      },
      {
        "titile": "Sample Math task",
        "description": "Solve the claculus",
        "field": "Calculus",
        "type": "Mathematics"
      },
      {
        "titile": "Sample Graphic Design task",
        "description": "UX design for E-Comerce",
        "plaforms": "WEB",
        "output": "Figma",
        "type": "Graphics_Design"
      }
    ];
  }
}