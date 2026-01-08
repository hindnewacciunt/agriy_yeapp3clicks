import 'package:flutter/material.dart';

class AppForm extends StatefulWidget {
  // Required for form validations
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Handles text onchange
  TextEditingController e2Controller;
  TextEditingController e7Controller;

  AppForm({required this.formKey, required this.e2Controller, required this.e7Controller});

  @override
  _AppFormState createState() => _AppFormState();
}
class _AppFormState extends State<AppForm> {
  String? _validateName(String? value) {
    if (value == null || value.length < 12) {
      return 'Name must be more than 2 characters';
    }
    return null;
  }

  String? _validateAge(String? value) {
    if (value == null || value.isEmpty) {
      return 'Age is required';
    }

    Pattern pattern = r'(?<=\s|^)\d+(?=\s|$)';
    RegExp regex = RegExp(pattern.toString());
    if (!regex.hasMatch(value)) {
      return 'Age must be a number';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      autovalidateMode: AutovalidateMode.always,
      key: widget.formKey,
      child: Column(
        children: <Widget>[
          TextFormField(
            controller: widget.e2Controller,
            keyboardType: TextInputType.text,
            decoration: InputDecoration(labelText: 'e2'),
            validator: _validateName,
          ),
          TextFormField(
            controller: widget.e7Controller,
            keyboardType: TextInputType.text,
            decoration: InputDecoration(labelText: 'e7'),
            validator: _validateAge,
          ),
        ],
      ),
    );
  }
}
// TODO Implement this library.