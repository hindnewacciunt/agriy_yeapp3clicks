import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:agriy_yeapp3clicks/models/geo_regions.dart';
class DropdownExample extends StatefulWidget {

  @override
  _DropdownExampleState createState() => _DropdownExampleState();
}
class _DropdownExampleState extends State<DropdownExample> {
  List<String> dropdownItems = []; // قائمة العناصر المنسدلة
  late String selectedItem = '';
  // جلب البيانات من الخادم
  Future<void> fetchData() async {
    var url = Uri.parse('https://api.yemaneat.com/locatindropdown.php');
    var response = await http.get(url);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      setState(() {
        dropdownItems = List<String>.from(data.map((item) => utf8.decode(item.toString().runes.toList())));
        if (dropdownItems.isNotEmpty) {
          selectedItem = dropdownItems[0];
        } else {
          selectedItem = '';
        }
      });
    } else {
      print('Failed to fetch data from server');
    }
  }
  @override
  void initState() {
    super.initState();
    fetchData(); // جلب البيانات عند تهيئة الصفحة
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dropdown Example'),
      ),
      body: Center(
        child: DropdownButton<String>(
          value: selectedItem,
          hint: Text(' صنعاء '),
          onChanged: (newValue) {
            setState(() {
              selectedItem = newValue!;
            });
          },
          items: dropdownItems.map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
        ),
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: DropdownExample(),
  ));
}