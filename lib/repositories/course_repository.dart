import 'dart:convert';
import 'package:calmemer/models/course.dart';
import 'package:calmemer/services/course_service.dart';
import 'package:hive/hive.dart';

class CourseRepository {
  final CourseService service;

  CourseRepository(this.service);

  Future<List<Course>> getCourses() async {
    final box = Hive.box('courses');

    try {
      final courses = await CourseService.fetchCourses();

      await box.put(
        'cachedCourses',
        jsonEncode(courses.map((e) => e.toJson()).toList()),
      );

      return courses;
    } catch (e) {
      final cached = box.get('cachedCourses');

      if (cached != null) {
        List data = jsonDecode(cached);

        return data.map((e) => Course.fromJson(e)).toList();
      }

      return [];
    }
  }
}
