import 'package:flutter/material.dart';
import '../services/user_storage.dart';

class ProfessionUsersPage extends StatefulWidget {
  final String job;
  const ProfessionUsersPage({super.key, required this.job});

  @override
  State<ProfessionUsersPage> createState() => _ProfessionUsersPageState();
}

class _ProfessionUsersPageState extends State<ProfessionUsersPage> {
  List<Map<String, dynamic>> users = [];

  @override
  void initState() {
    super.initState();
    loadUsers();
  }

  void loadUsers() async {
    
    await UserStorage.addDefaultUsers();
    final data = await UserStorage.getUsersByJob(widget.job);
    setState(() {
      users = data;
    });
  }

  Widget buildRatingStars(String ratingStr) {
    int rating = int.tryParse(ratingStr) ?? 0;
    return Row(
      children: List.generate(5, (index) {
        return Icon(
          index < rating ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: 20,
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'المستخدمون - ${widget.job}',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: Colors.indigo,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: users.isEmpty
          ? const Center(
              child: Text(
                'لا يوجد مستخدمين بعد',
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 4,
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: const CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.blueAccent,
                      child: Icon(Icons.person, size: 30, color: Colors.white),
                    ),
                    title: Text(
                      user['name'],
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text('المهنة: ${user['job']}'),
                        Text('مكان العمل: ${user['location']}'),
                        Text('رقم الهاتف: ${user['phone']}'),
                        const SizedBox(height: 4),
                        buildRatingStars(user['rating']),
                      ],
                    ),
                    trailing: IconButton(
                      icon: Icon(
                        user['favorite'] ? Icons.favorite : Icons.favorite_border,
                        color: Colors.red,
                        size: 28,
                      ),
                      onPressed: () async {
                        setState(() {
                          user['favorite'] = !user['favorite'];
                        });
                        final allUsers = await UserStorage.getAllUsers();
                        final indexAll = allUsers.indexWhere((u) => u['name'] == user['name']);
                        if (indexAll != -1) {
                          allUsers[indexAll]['favorite'] = user['favorite'];
                          await UserStorage.updateAllUsers(allUsers);
                        }
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}