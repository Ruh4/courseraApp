import 'package:calmemer/models/course.dart';
import 'package:calmemer/services/course_service.dart';
import 'package:flutter/material.dart';

class CourseScreen extends StatefulWidget {
  @override
  State<CourseScreen> createState() => _CourseScreenState();
}

class _CourseScreenState extends State<CourseScreen> {

  late Future<List<Course>> futureCourses;

  @override
  void initState() {
    super.initState();

    // ✅ FETCH COURSES
    futureCourses = CourseService.fetchCourses();
  }

  // ✅ REFRESH METHOD
  void refreshCourses() {
    setState(() {
      futureCourses = CourseService.fetchCourses();
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text('API Courses'),
        backgroundColor: Colors.blue,
      ),

      // ✅ ADD BUTTON
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,

        child: Icon(Icons.add),

        onPressed: () {
          showAddDialog();
        },
      ),

      body: FutureBuilder<List<Course>>(

        future: futureCourses,

        builder: (context, snapshot) {

          // ✅ LOADING
          if (snapshot.connectionState ==
              ConnectionState.waiting) {

            return Center(
              child: CircularProgressIndicator(),
            );
          }

          // ✅ ERROR
          if (snapshot.hasError) {

            return Center(
              child: Text('Error loading courses'),
            );
          }

          // ✅ DATA
          final courses = snapshot.data!;

          return ListView.builder(

            itemCount: courses.length,

            itemBuilder: (context, index) {

              final course = courses[index];

              return Card(
                margin: EdgeInsets.all(10),

                child: ListTile(

                  leading: CircleAvatar(
                    child: Text(course.id.toString()),
                  ),

                  title: Text(course.title),

                  subtitle: Text(course.body),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,

                    children: [

                      // ✅ EDIT
                      IconButton(
                        icon: Icon(Icons.edit,
                            color: Colors.blue),

                        onPressed: () {
                          showEditDialog(course);
                        },
                      ),

                      // ✅ DELETE
                      IconButton(
                        icon: Icon(Icons.delete,
                            color: Colors.red),

                        onPressed: () async {

                          // CONFIRM DELETE
                          showDialog(
                            context: context,

                            builder: (_) {

                              return AlertDialog(

                                title: Text('Delete Course'),

                                content: Text(
                                  'Are you sure?',
                                ),

                                actions: [

                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },

                                    child: Text('Cancel'),
                                  ),

                                  TextButton(
                                    onPressed: () async {

                                      await CourseService
                                          .deleteCourse(
                                        course.id,
                                      );

                                      Navigator.pop(context);

                                      refreshCourses();

                                      ScaffoldMessenger.of(
                                              context)
                                          .showSnackBar(

                                        SnackBar(
                                          content: Text(
                                            'Course Deleted',
                                          ),
                                        ),
                                      );
                                    },

                                    child: Text('Delete'),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  // ✅ ADD COURSE DIALOG
  void showAddDialog() {

    final titleController =
        TextEditingController();

    final bodyController =
        TextEditingController();

    showDialog(
      context: context,

      builder: (_) {

        return AlertDialog(

          title: Text('Add Course'),

          content: Column(
            mainAxisSize: MainAxisSize.min,

            children: [

              TextField(
                controller: titleController,

                decoration: InputDecoration(
                  labelText: 'Title',
                ),
              ),

              SizedBox(height: 10),

              TextField(
                controller: bodyController,

                decoration: InputDecoration(
                  labelText: 'Description',
                ),
              ),
            ],
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: Text('Cancel'),
            ),

            ElevatedButton(
              onPressed: () async {

                await CourseService.addCourse(
                  titleController.text,
                  bodyController.text,
                );

                Navigator.pop(context);

                refreshCourses();

                ScaffoldMessenger.of(context)
                    .showSnackBar(

                  SnackBar(
                    content:
                        Text('Course Added'),
                  ),
                );
              },

              child: Text('Add'),
            ),
          ],
        );
      },
    );
  }

  // ✅ EDIT DIALOG
  void showEditDialog(Course course) {

    final titleController =
        TextEditingController(
      text: course.title,
    );

    final bodyController =
        TextEditingController(
      text: course.body,
    );

    showDialog(
      context: context,

      builder: (_) {

        return AlertDialog(

          title: Text('Edit Course'),

          content: Column(
            mainAxisSize: MainAxisSize.min,

            children: [

              TextField(
                controller: titleController,

                decoration: InputDecoration(
                  labelText: 'Title',
                ),
              ),

              SizedBox(height: 10),

              TextField(
                controller: bodyController,

                decoration: InputDecoration(
                  labelText: 'Description',
                ),
              ),
            ],
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: Text('Cancel'),
            ),

            ElevatedButton(
              onPressed: () async {

                await CourseService.updateCourse(
                  course.id,
                  titleController.text,
                  bodyController.text,
                );

                Navigator.pop(context);

                refreshCourses();

                ScaffoldMessenger.of(context)
                    .showSnackBar(

                  SnackBar(
                    content:
                        Text('Course Updated'),
                  ),
                );
              },

              child: Text('Update'),
            ),
          ],
        );
      },
    );
  }
}