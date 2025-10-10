import 'package:flutter/material.dart';
import '../models/user_data.dart';
import '../widgets/form_fields.dart';
import '../widgets/result_dialog.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _ageController = TextEditingController();
  String _gender = "Male";

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final user = UserData.fromControllers(
        nameCtrl: _nameController,
        emailCtrl: _emailController,
        ageCtrl: _ageController,
        gender: _gender,
      );

      showDialog(
        context: context,
        builder: (_) => ResultDialog(data: user.toMap()),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("User Registration")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              CustomTextFormField(
                controller: _nameController,
                label: "Name",
                validator: (val) =>
                val!.isEmpty ? "Enter your name" : null,
              ),
              CustomTextFormField(
                controller: _emailController,
                label: "Email",
                keyboardType: TextInputType.emailAddress,
                validator: (val) {
                  if (val == null || val.isEmpty) return "Enter email";
                  if (!val.contains("@")) return "Enter a valid email";
                  return null;
                },
              ),
              CustomTextFormField(
                controller: _ageController,
                label: "Age",
                keyboardType: TextInputType.number,
                validator: (val) {
                  if (val == null || val.isEmpty) return "Enter age";
                  final age = int.tryParse(val);
                  if (age == null || age <= 0) return "Enter valid age";
                  return null;
                },
              ),
              const SizedBox(height: 10),
              const Text("Gender", style: TextStyle(fontWeight: FontWeight.bold)),
              RadioListTile<String>(
                title: const Text("Male"),
                value: "Male",
                groupValue: _gender,
                onChanged: (val) => setState(() => _gender = val!),
              ),
              RadioListTile<String>(
                title: const Text("Female"),
                value: "Female",
                groupValue: _gender,
                onChanged: (val) => setState(() => _gender = val!),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitForm,
                child: const Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
