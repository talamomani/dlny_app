import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class UserStorage {
  
  static Future<void> addUser(Map<String, dynamic> user) async {
    final prefs = await SharedPreferences.getInstance();
    final usersString = prefs.getString('users');
    List<dynamic> users = usersString != null ? jsonDecode(usersString) : [];
    users.add(user);
    prefs.setString('users', jsonEncode(users));
  }

  
  static Future<List<Map<String, dynamic>>> getAllUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final usersString = prefs.getString('users');
    if (usersString == null) return [];
    final List<dynamic> data = jsonDecode(usersString);
    return List<Map<String, dynamic>>.from(data);
  }

  
  static Future<List<Map<String, dynamic>>> getUsersByJob(String job) async {
    final all = await getAllUsers();
    return all.where((user) => user['job'] == job).toList();
  }

 
  static Future<void> updateUsers(List<Map<String, dynamic>> users) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('users', jsonEncode(users));
  }

  static Future<void> clearAllUsers() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.remove('users');
  }
}

