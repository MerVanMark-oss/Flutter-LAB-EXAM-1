import 'package:flutter/material.dart';

class StudentDashboard extends StatelessWidget {
  StudentDashboard({super.key});

  final List<Map<String, String>> subjects = [
    {
      "subject": "Mobile App Development",
      "instructor": "Mr. Velez",
      "schedule": "Mon/Wed 10:00 - 11:30 AM",
    },
    {
      "subject": "Database Systems",
      "instructor": "Mr. Renz",
      "schedule": "Tue/Thu 1:00 - 2:30 PM",
    },
    {
      "subject": "Operating Systems",
      "instructor": "Dr. Velchez",
      "schedule": "Fri 8:00 - 11:00 AM",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              print("Logout clicked");
            },
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print("Add Subject Clicked!");
        },
        child: const Icon(Icons.add),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Profile Header
            Row(
              children: [

                const CircleAvatar(
                  radius: 35,
                  backgroundImage: AssetImage(
                    "assets/mark.jpg",
                  ),
                ),

                const SizedBox(width: 15),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [

                    Text(
                      "Mer Van Mark Equibal",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 5),

                    Text(
                      "ID: 537458",
                      style: TextStyle(fontSize: 15),
                    ),

                    Text(
                      "BSIT 3RD YEAR",
                      style: TextStyle(fontSize: 15),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Student Information Card
              Card(
              elevation: 4,
              child: Column(
                children: const [

                  ListTile(
                    leading: Icon(Icons.email),
                    title: Text("m.equibal.537458@umindanao.edu.ph"),
                  ),

                  Divider(),

                  ListTile(
                    leading: Icon(Icons.phone),
                    title: Text("+63 9301585200"),
                  ),

                  Divider(),

                  ListTile(
                    leading: Icon(Icons.home),
                    title: Text("Mintal, Davao City, Philippines"),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Subjects",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Column(
              children: subjects.map((subject) {
                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    title: Text(
                      subject["subject"]!,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                            "Instructor: ${subject["instructor"]}"),
                        Text(
                            "Schedule: ${subject["schedule"]}"),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}