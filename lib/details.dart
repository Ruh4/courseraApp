import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final String subject;

  DetailScreen({required this.subject});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text(subject)),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              child: Image.asset(
                'assets/images/tronomy.png',
                width: double.infinity,
                height: 180,
                fit: BoxFit.cover,
              ),
            ),

            SizedBox(height: 15),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                subject,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),

            SizedBox(height: 10),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                getCourseInfo(subject),
                style: TextStyle(fontSize: 15, color: Colors.black87),
              ),
            ),

            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Course Timeline',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Week 1: Introduction\nWeek 2: Basics\nWeek 3: Advanced Topics',
                style: TextStyle(color: Colors.grey),
              ),
            ),

            SizedBox(height: 20),

            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  buildBox('Assignment', Icons.assignment),
                  SizedBox(height: 10),
                  buildBox('Attendance', Icons.check_circle),
                  SizedBox(height: 10),
                  buildBox('Quiz', Icons.quiz),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ✅ COURSE DESCRIPTION (3 LINES EACH)
  String getCourseInfo(String subject) {
    if (subject == 'Mobile App Development') {
      return '• Learn Flutter basics\n'
          '• UI design & layouts\n'
          '• Build mobile apps';
    } else if (subject == 'Software Re-engineering') {
      return '• Software redesign concepts\n'
          '• System improvement methods\n'
          '• Code refactoring basics';
    } else {
      return '• Game design basics\n'
          '• Logic building\n'
          '• Simple game development';
    }
  }

  // ✅ SIMPLE BOX WIDGET
  Widget buildBox(String title, IconData icon) {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.blue),
          SizedBox(height: 5),
          Text(title, style: TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
