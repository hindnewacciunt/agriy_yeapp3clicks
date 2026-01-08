import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'package:agriy_yeapp3clicks/env.sample.dart';
import 'package:agriy_yeapp3clicks/view/widget/form.dart';

class Create extends StatefulWidget {
  final Function refreshStudentList;

  Create({required this.refreshStudentList});

  @override
  _CreateState createState() => _CreateState();
}

class _CreateState extends State<Create> {
  // Required for form validations
  final formKey = GlobalKey<FormState>();

  // Handles text onchange
  TextEditingController e2Controller = new TextEditingController();
  TextEditingController e7Controller = new TextEditingController();

  // Http post request to create new data
  Future _createStudent() async {
    return await http.post(
      "${Env.URL_PREFIX}/create.php" as Uri,
      body: {
        "name":e2Controller,
        "age": e7Controller.text,
      },
    );
  }

  void _onConfirm(context) async {
    await _createStudent();

    // Remove all existing routes until the Home.dart, then rebuild Home.
    Navigator.of(context)
        .pushNamedAndRemoveUntil('/', (Route<dynamic> route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Create"),
      ),
      bottomNavigationBar: BottomAppBar(
        child: TextButton(
          child: Text("CONFIRM"),
          // color: Colors.blue,
          // textColor: Colors.white,
          onPressed: () {
            if (formKey.currentState!.validate()) {
              _onConfirm(context);
            }
          },
        ),
      ),
      body: Container(
        height: double.infinity,
        padding: EdgeInsets.all(20),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(12),
            child: AppForm(
              formKey: formKey,
              e2Controller: e2Controller,
            e7Controller: e7Controller
            ),
          ),
        ),
      ),
    );
  }
}