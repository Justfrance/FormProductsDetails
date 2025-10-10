import 'package:flutter/material.dart';

class UserData {
  final String name;
  final String email;
  final int age;
  final String gender;

  UserData({
    required this.name,
    required this.email,
    required this.age,
    required this.gender,
  });

  Map<String, dynamic> toMap() {
    return {
      'Name': name,
      'Email': email,
      'Age': age,
      'Gender': gender,
    };
  }

  factory UserData.fromControllers({
    required TextEditingController nameCtrl,
    required TextEditingController emailCtrl,
    required TextEditingController ageCtrl,
    required String gender,
  }) {
    return UserData(
      name: nameCtrl.text.trim(),
      email: emailCtrl.text.trim(),
      age: int.tryParse(ageCtrl.text.trim()) ?? 0,
      gender: gender,
    );
  }
}