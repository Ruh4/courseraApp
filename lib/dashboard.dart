import 'package:calmemer/course_screen.dart';
import 'package:calmemer/details.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  final String userName;

  DashboardScreen({required this.userName});

  final List<String> subjects = [
    'Mobile App Development',
    'Software Re-engineering',
    'Management Information Systems (MIS)',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,

          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,

                    child: Icon(Icons.person, size: 35, color: Colors.blue),
                  ),

                  SizedBox(height: 10),

                  Text(
                    userName,

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            ListTile(
              leading: Icon(Icons.phone_android),
              title: Text('CID:SE2001'),
              onTap: () => Navigator.pop(context),
            ),

            ListTile(
              leading: Icon(Icons.data_array),
              title: Text('CID:SE2002'),
              onTap: () => Navigator.pop(context),
            ),

            ListTile(
              leading: Icon(Icons.computer),
              title: Text('CID:SE2003'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),

      appBar: AppBar(
        title: Text('Dashboard'),

        backgroundColor: const Color.fromARGB(255, 106, 181, 244),

        actions: [
          IconButton(
            icon: Icon(Icons.logout),

            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.blue.shade100,

                  child: Icon(Icons.person, color: Colors.blue),
                ),

                SizedBox(width: 12),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text('Welcome,', style: TextStyle(color: Colors.grey)),

                    Text(
                      userName,

                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            SizedBox(height: 25),
            SizedBox(
              width: double.infinity,

              child: ElevatedButton.icon(
                icon: Icon(Icons.cloud),

                label: Text('Open API Courses'),

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 14),
                ),

                onPressed: () {
                  Navigator.push(
                    context,

                    MaterialPageRoute(builder: (_) => CourseScreen()),
                  );
                },
              ),
            ),

            Text(
              'Subjects',

              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            SizedBox(height: 5),

            Text(
              'Select a subject to continue',

              style: TextStyle(color: Colors.grey),
            ),

            SizedBox(height: 20),

            Expanded(
              child: ListView.separated(
                itemCount: subjects.length,

                separatorBuilder: (_, __) => SizedBox(height: 10),

                itemBuilder: (context, index) {
                  return Container(
                    padding: EdgeInsets.symmetric(vertical: 5),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(12),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),

                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.blue.shade100,

                        child: Icon(Icons.book, color: Colors.blue),
                      ),

                      title: Text(
                        subjects[index],

                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      trailing: Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: Colors.grey,
                      ),

                      onTap: () {
                        Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder: (_) =>
                                DetailScreen(subject: subjects[index]),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
