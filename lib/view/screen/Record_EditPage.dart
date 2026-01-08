import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;

class  Record_EditPage extends StatefulWidget {
  final int  maa1;
  final List maa2;

  const Record_EditPage({Key? key, required this.maa1, required this.maa2}) : super(key: key);

  @override
  _Record_EditPageState createState() => _Record_EditPageState();
}

class _Record_EditPageState extends State<Record_EditPage> {


  List<String> dropdownLocItems = []; // قائمة العناصر المناطق
  late String selectedLocItem = '';
  // جلب البيانات من المناطق
  Future<void> fetchLocData() async {
    var url = Uri.parse('https://api.yemaneat.com/locatindropdown.php');
    var response = await http.get(url);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      setState(() {
        dropdownLocItems = List<String>.from(data.map((item) => utf8.decode(item.toString().runes.toList())));
        if (dropdownLocItems.isNotEmpty) {
          selectedLocItem = dropdownLocItems[0];
        } else {
          selectedLocItem = '';
        }
      });
    } else {
      print('Failed to fetch data from server');
    }
  }

  List<String> dropdownItems = []; // قائمة المواسم المنسدلة
  late String selectedItem = '';
  // جلب البيانات من المواسم
  Future<void> fetchData() async {
    var url = Uri.parse('https://api.yemaneat.com/drop_seasons.php');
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
  // قائمة العناصر المزارع
  List<String> dropdownFarmItems = [];
  late String selectedFarmItem = '';
  // جلب البيانات من الخادم
  Future<void> fetchFarmData() async {
    var url = Uri.parse('https://api.yemaneat.com/drop_farm.php');
    var response = await http.get(url);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      setState(() {
        dropdownFarmItems = List<String>.from(data.map((item) => utf8.decode(item.toString().runes.toList())));
        if (dropdownFarmItems.isNotEmpty) {
          selectedFarmItem = dropdownFarmItems[0];
        } else {
          selectedFarmItem = '';
        }
      });
    } else {
      print('Failed to fetch data from server');
    }
  }

  @override
  void initState() {
    super.initState();
    fetchData();
    fetchFarmData();
    fetchLocData();// جلب البيانات عند تهيئة الصفحة
  }
  TextEditingController maa1Controller = TextEditingController();
  TextEditingController maa2Controller = TextEditingController();
  TextEditingController maa3Controller = TextEditingController();
  TextEditingController maa4Controller = TextEditingController();
  TextEditingController maa5Controller = TextEditingController();
  TextEditingController maa6Controller = TextEditingController();
  TextEditingController maa7Controller = TextEditingController();
  TextEditingController maa8Controller = TextEditingController();
  TextEditingController maa9Controller = TextEditingController();
  TextEditingController maa10Controller = TextEditingController();
  TextEditingController e6Controller = TextEditingController();

  Future<void> _updateForm() async {
    String maa1 = maa1Controller.text;
    String maa2 = maa2Controller.text;
    String maa3 = maa3Controller.text;
    String maa4 = maa4Controller.text;
    String maa5 = maa5Controller.text;
    String maa6 = maa6Controller.text;
    String maa7 = maa7Controller.text;
    String maa8 = maa8Controller.text;
    String maa9 = maa9Controller.text;
    String maa10 = maa10Controller.text;
    String e6 = e6Controller.text;

    var url = Uri.parse('https://api.yemaneat.com/main_agri_act.php');
    var response = await http.post(url, body: {
      'maa1': maa1,
      'maa2': maa2,
      'maa3': maa3,
      'maa4': maa4,
      'maa5': maa5,
      'maa6': maa6,
      'maa7': maa7,
      'maa8': maa8,
      'maa9': maa9,
      'maa10': maa10,
      'e6': e6Controller,
    });

    if (response.statusCode == 200) {
      Fluttertoast.showToast(
        msg: "تم الحفظ بنجاح",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.green,
        textColor: Colors.white,
        fontSize: 16.0,
      );
      Navigator.pop(context);
    } else {
      Fluttertoast.showToast(
        msg: "حدث خطأ أثناء الحفظ",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(

          appBar:AppBar(

            title: Text('تعديل سجل زراعي  ', style: TextStyle(
              fontSize: 25,
              color: Colors.white,
            ),),
            // leading: Icon(Icons.menu),
            actions: [
              Icon(Icons.location_city),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),

              ),
              Icon(Icons.more_vert),
            ],
            iconTheme: IconThemeData(color: Colors.white),

            backgroundColor: Colors.green[500],
          ),
    body: SingleChildScrollView(
    child: Padding(
    padding: const EdgeInsets.all(16.0),
    child: Column(
    children: [


      Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(5.0),
        ),
        child: DropdownButton<String>(
          isExpanded: true,
          value: selectedItem,
          items: dropdownItems.map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
          onChanged: (newValue) {
            setState(() {
              selectedItem = newValue!;
            });
          },
          hint: Text(
            'الموسم الزراعي',
            style: GoogleFonts.cairo(
                color: Color.fromRGBO(153, 153, 153, 1),
                fontSize: 18),
          ),
          underline: SizedBox(),

        ),
      ),
      SizedBox(height: 10),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(5.0),
        ),
        child: DropdownButton<String>(
          isExpanded: true,
          value: selectedLocItem,
          items: dropdownLocItems.map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
          onChanged: (newValue) {
            setState(() {
              selectedLocItem = newValue!;
            });
          },
          hint: Text(
            'المنطقة',
            style: GoogleFonts.cairo(
                color: Color.fromRGBO(153, 153, 153, 1),
                fontSize: 18),
          ),
          underline: SizedBox(),

        ),
      ),
      SizedBox(height: 10),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(5.0),
        ),
        child: DropdownButton<String>(
          isExpanded: true,
          value: selectedFarmItem,
          items: dropdownFarmItems.map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
          onChanged: (newValue) {
            setState(() {
              selectedFarmItem = newValue!;
            });
          },
          hint: Text(
            'المزرعة',
            style: GoogleFonts.cairo(
                color: Color.fromRGBO(153, 153, 153, 1),
                fontSize: 18),
          ),
          underline: SizedBox(),

        ),
      ),
      SizedBox(height: 10),


      SizedBox(height: 16.0),
      ElevatedButton(
        onPressed: () {
          _updateForm();
        },
        style: ElevatedButton.styleFrom(
          primary: Colors.green, // تعيين لون الخلفية إلى اللون الأخضر
        ),
        child: Container(
          alignment: Alignment.center,
          height: 54,
          child: const Text(
            'تعديل السجل ',

            style: TextStyle(
              fontSize: 25,
              color: Colors.white,
            ),

          ),

        ),

      ),

    ],
    ),
    ),
    ),
        ),
    );
  }
}