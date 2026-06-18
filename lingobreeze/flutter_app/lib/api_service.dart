import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<List<dynamic>> getWords() async {
    final response = await http.get(
      Uri.parse("http://10.16.240.34:3000/words"),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    throw Exception("Failed to load words");
  }
}
