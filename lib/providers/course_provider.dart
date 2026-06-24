import 'package:calmemer/models/course.dart';
import 'package:calmemer/repositories/course_repository.dart';
import 'package:calmemer/services/course_service.dart';
import 'package:flutter/material.dart';

class CourseProvider extends ChangeNotifier {
  bool isLoading = false;

  List<Course> courses = [];

  String? error;

  final repository = CourseRepository(CourseService());

  Future<void> fetchCourses() async {
    isLoading = true;
    error = null;

    notifyListeners();

    try {
      courses = await repository.getCourses();
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;

    notifyListeners();
  }
}
