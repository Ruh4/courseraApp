import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/course.dart';

class CourseService {

  static const String url =
      'https://jsonplaceholder.typicode.com/posts';

  // ✅ GET
  static Future<List<Course>> fetchCourses() async {

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {

      List data = jsonDecode(response.body);

      return data
          .map((json) => Course.fromJson(json))
          .toList();

    } else {
      throw Exception('Failed to load courses');
    }
  }

  // ✅ POST
  static Future<void> addCourse(
      String title,
      String body,
  ) async {

    await http.post(
      Uri.parse(url),

      body: {
        'title': title,
        'body': body,
      },
    );
  }

  // ✅ PUT
  static Future<void> updateCourse(
      int id,
      String title,
      String body,
  ) async {

    await http.put(
      Uri.parse('$url/$id'),

      body: {
        'title': title,
        'body': body,
      },
    );
  }

  // ✅ DELETE
  static Future<void> deleteCourse(int id) async {

    await http.delete(
      Uri.parse('$url/$id'),
    );
  }
}