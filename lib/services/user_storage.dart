import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class UserStorage {
  
  static Future<void> addUser(Map<String, dynamic> user) async {
    final prefs = await SharedPreferences.getInstance();
    final usersString = prefs.getString('users');
    List<dynamic> users = usersString != null ? jsonDecode(usersString) : [];
    users.add(user);
    await prefs.setString('users', jsonEncode(users));
  }

  
  static Future<List<Map<String, dynamic>>> getAllUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final usersString = prefs.getString('users');
    if (usersString == null) return [];
    final List<dynamic> data = jsonDecode(usersString);
    return List<Map<String, dynamic>>.from(data);
  }

  
  static Future<void> updateAllUsers(List<Map<String, dynamic>> users) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('users', jsonEncode(users));
  }

  
  static Future<List<Map<String, dynamic>>> getUsersByJob(String job) async {
    final allUsers = await getAllUsers();
    return allUsers.where((user) => user['job'] == job).toList();
  }

  
  static Future<void> addDefaultUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final usersString = prefs.getString('users');
    if (usersString != null) return; 

    
    final defaultUsers = [
      {'name': 'أحمد', 'phone': '010111111', 'job': 'دهان', 'location': 'عمّان', 'experience': '3', 'rating': '5', 'favorite': false},
      {'name': 'عمار', 'phone': '010222222', 'job': 'نجار', 'location': 'الزرقاء', 'experience': '5', 'rating': '5', 'favorite': false},
      {'name': 'محمد', 'phone': '010333333', 'job': 'سباك', 'location': 'إربد', 'experience': '4', 'rating': '5', 'favorite': false},
      {'name': 'خالد', 'phone': '010444444', 'job': 'حداد', 'location': 'الكرك', 'experience': '6', 'rating': '5', 'favorite': false},
      {'name': 'عامر', 'phone': '010555555', 'job': 'دهان', 'location': 'العقبة', 'experience': '2', 'rating': '5', 'favorite': false},
    ];

    await prefs.setString('users', jsonEncode(defaultUsers));
  }
}