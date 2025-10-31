import 'package:flutter/material.dart';
import 'profession_users_page.dart';

class Choosetheservices extends StatelessWidget {
  final Map<String, dynamic>? userData;
  const Choosetheservices({super.key, this.userData});

  @override
  Widget build(BuildContext context) {
    final jobs = ['حداد', 'نجار', 'سباك', 'دهين'];

    return Scaffold(
      appBar: AppBar(title: const Text("اختر الخدمة")),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
        ),
        itemCount: jobs.length,
        itemBuilder: (context, index) {
          final job = jobs[index];
          return ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProfessionUsersPage(job: job),
                ),
              );
            },
            child: Text(
              job,
              style: const TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold),
            ),
          );
        },
      ),
    );
  }
}