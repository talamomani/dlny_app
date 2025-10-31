import 'package:flutter/material.dart';
import '../services/user_storage.dart';
import 'profession_users_page.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});
  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController name = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController location = TextEditingController();
  final TextEditingController experience = TextEditingController();

  final List<String> jobs = ['دهان', 'نجار', 'سباك', 'حداد'];
  String? selectedJob;

  @override
  void initState() {
    super.initState();
    UserStorage.addDefaultUsers(); 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50], 
      appBar: AppBar(title: const Text("إنشاء حساب"), backgroundColor: Colors.blue),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(20),
            margin: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 5)),
              ],
            ),
            child: Column(
              children: [
                TextField(controller: name, decoration: const InputDecoration(labelText: "الاسم")),
                const SizedBox(height: 10),
                TextField(controller: phone, decoration: const InputDecoration(labelText: "رقم الهاتف")),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(labelText: "المهنة"),
                  value: selectedJob,
                  items: jobs.map((job) => DropdownMenuItem(value: job, child: Text(job))).toList(),
                  onChanged: (value) => setState(() => selectedJob = value),
                ),
                const SizedBox(height: 10),
                TextField(controller: location, decoration: const InputDecoration(labelText: "مكان العمل")),
                const SizedBox(height: 10),
                TextField(controller: experience, decoration: const InputDecoration(labelText: "سنوات الخبرة")),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () async {
                    if (name.text.isEmpty || phone.text.isEmpty || selectedJob == null || location.text.isEmpty || experience.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('يرجى تعبئة جميع الحقول')));
                      return;
                    }
                    final newUser = {
                      'name': name.text,
                      'phone': phone.text,
                      'job': selectedJob!,
                      'location': location.text,
                      'experience': experience.text,
                      'rating': '5',
                      'favorite': false,
                    };
                    await UserStorage.addUser(newUser);
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => ProfessionUsersPage(job: selectedJob!)));
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, padding: const EdgeInsets.symmetric(vertical: 14)),
                  child: const Text("إضافة المستخدم"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
