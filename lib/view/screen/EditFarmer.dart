import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class EditFarmerPage extends StatefulWidget {
  final String e1;

  EditFarmerPage({required this.e1});

  @override
  _EditFarmerPageState createState() => _EditFarmerPageState();
}

class _EditFarmerPageState extends State<EditFarmerPage> {
  TextEditingController e2Controller = TextEditingController();
  TextEditingController e3Controller = TextEditingController();
  TextEditingController e6Controller = TextEditingController();

  Future fetchFarmerData() async {
    var url = Uri.parse('https://api.yemaneat.com/edit_farmer.php');
    var response = await http.post(url, body: {"e1": widget.e1});

    if (response.statusCode == 200) {
      // Parse the response body
      var data = json.decode(response.body);

      setState(() {
        // Update the field values with the fetched data
        e2Controller.text = data['e2'];
        e3Controller.text = data['e3'];
        e6Controller.text = data['e6'];
      });
    } else {
      // Handle error case
      print('Failed to fetch farmer data');
    }
  }

  Future editFarmer() async {
    var url = Uri.parse('https://api.yemaneat.com/edit_farmer.php');
    var response = await http.post(url, body: {
      "e1": widget.e1,
      "e2": e2Controller.text,
      "e3": e3Controller.text,
      "e6": e6Controller.text,
    });

    if (response.statusCode == 200) {
      // Handle success case
      print('Farmer data updated successfully');

      // Show a toast message with green background and white text
      Fluttertoast.showToast(
        msg: 'تم التعديل',
        backgroundColor: Colors.green,
        textColor: Colors.white,
      );

      // Navigate back to the previous screen
      Navigator.pop(context);
    } else {
      // Handle error case
      print('Failed to update farmer data');
    }
  }

  @override
  void initState() {
    fetchFarmerData();
    editFarmer();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
        textDirection: TextDirection.rtl,
        child:Scaffold(
      appBar: AppBar(
        title: Text('تعديل مزارع'),
        backgroundColor: Colors.green[500],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: e2Controller,
                decoration: InputDecoration(labelText: 'الاسم'),
              ),
              TextField(
                controller: e3Controller,
                decoration: InputDecoration(labelText: 'رقم العاتف'),
              ),
              TextField(
                controller: e6Controller,
                decoration: InputDecoration(labelText: 'المنطقة'),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  editFarmer();
                },
                child: Text('حفظ التعديل'),
              ),
            ],
          ),
        ),
      ),
    ));
  }
}