import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_date_pickers/flutter_date_pickers.dart';

import 'package:agriy_yeapp3clicks/models/server.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
// import 'package:intl/intl.dart';
import 'Page2.dart';

class Createfarmer extends StatefulWidget {

  @override
  _CreatePostState createState() => _CreatePostState();
}
class _CreatePostState extends State<Createfarmer> {
  DateTime selectedDateDepart = DateTime.now();
  TextEditingController e2Controller = TextEditingController();
  TextEditingController e5Controller = TextEditingController(text: '2');
  TextEditingController e7Controller = TextEditingController();
  TextEditingController e8Controller = TextEditingController();
  TextEditingController e9Controller =  TextEditingController();
  TextEditingController e10Controller = TextEditingController();
  TextEditingController e11Controller = TextEditingController();
  TextEditingController e12Controller = TextEditingController();
  TextEditingController e13Controller = TextEditingController();
  TextEditingController e14Controller = TextEditingController();
  TextEditingController e15Controller = TextEditingController();
  // List<String> options = <String>['اليمن ', 'الحزم', 'الجوف','المنطقة'];
  // String dropdownValue = 'المنطقة';
  // String selectedValue = '';
  // List<String> dropdownItems = [];
  // Future<void> fetchData() async {
  //   final response = await http.get(Uri.parse('https://api.yemaneat.com/drop_farmer.php'));
  //   if (response.statusCode == 200) {
  //     final data = jsonDecode(response.body);
  //     setState(() {
  //       dropdownItems = List<String>.from(data['entities']);
  //     });
  //   }
  // }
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
    // e9Controller.addListener(updateSelectedValue);
    fetchData();
  }

  // void updateSelectedValue() {
  //   setState(() {
  //     selectedValue = e9Controller.text;
  //   });
  // }
  Future<void> _submitForm() async {
    String e2Value = e2Controller.text;
    String e5Value = e5Controller.text;
    String e7Value = e7Controller.text;
    String e8Value = e8Controller.text;
    String e9Value = e9Controller.text;
    String e10Value = e10Controller.text;
    String e11Value = e11Controller.text;
    String e12Value = e12Controller.text;
    String e13Value = e13Controller.text;
    String e14Value = e14Controller.text;
    String e15Value = e14Controller.text;
    var url = Uri.parse('https://api.yemaneat.com/create_farmer.php');
    var response = await http.post(url, body: {
      'e2': e2Value,
      'e5': e5Value,
      'e7': e7Value,
      'e8': e8Value,
      'e9': e9Value,
      'e10': e10Value,
      'e11': e11Value,
      'e12': e12Value,
      'e13': e13Value,
      'e14': e14Value,
      'e15': e14Value,
    });

    if (response.statusCode == 200) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text('تمت الاضافة'),
            content: Text('تم إرسال النموذج بنجاح'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Page2(),
                    ),
                  );
                },
                child: Text('موافق'),
              ),
            ],
          );
        },
      );
    } else {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text('Error'),
            content: Text('حدث خطأ أثناء إرسال النموذج'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text('موافق'),
              ),
            ],
          );
        },
      );
    }
  }
  Future<void> _selectDateDepart(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDateDepart,
      firstDate: DateTime(2022, 8),
      lastDate: DateTime(2050),
    );
    if (picked != null && picked != selectedDateDepart) {
      setState(() {
        selectedDateDepart = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
          appBar:AppBar(

            title: Text('مزارع جديد',
              style: GoogleFonts.cairo(
                color: Color.fromRGBO(255, 255, 255, 1.0),
                fontSize: 18,
              ),),
            // leading: Icon(Icons.menu),
            actions: [
              Icon(Icons.location_on),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Icon(Icons.person),
              ),
              Icon(Icons.more_vert),
            ],
            iconTheme: IconThemeData(color: Colors.white),

            backgroundColor: Colors.green[500],
          ),
          body: Padding(
            padding: EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 16.0),
                  TextField(
                    textAlign: TextAlign.end,
                    style: GoogleFonts.cairo(
                        color: Color.fromRGBO(153, 153, 153, 1),
                        fontSize: 18),
                    controller: e2Controller,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(labelText: ' اسم المزارع',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                      contentPadding: const EdgeInsets.all(10.0),
                      suffixIcon: Icon(Icons.person),
                    ),
                  ),
                  SizedBox(height: 16.0),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                    child:  DropdownButton<String>(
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
                        'المنطقة',
                        style: GoogleFonts.cairo(
                            color: Color.fromRGBO(153, 153, 153, 1),
                            fontSize: 18),
                      ),
                      underline: SizedBox(),

                    ),
                  ),

                  SizedBox(height: 16.0),
                  TextField(
                    controller: e7Controller,
                    textAlign: TextAlign.right,
                    style: GoogleFonts.cairo(
                      color: Color.fromRGBO(153, 153, 153, 1),
                      fontSize: 18,
                    ),
                    keyboardType: TextInputType.number,

                    decoration: InputDecoration(
                      labelText: 'رقم الهاتف ',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                      contentPadding: const EdgeInsets.all(10.0),

                      suffixIcon: Icon(Icons.phone_android_rounded),
                    ),
                  ),
                  SizedBox(height: 16.0),

                  ElevatedButton(
                    onPressed: () => _selectDateDepart(context),
                    style: ElevatedButton.styleFrom(
                      primary: Color.fromRGBO(224, 224, 224, 1.0),
                      textStyle: GoogleFonts.cairo(
                        fontSize: 18,
                      ),
                      padding: const EdgeInsets.all(10.0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                    ),
                    child: Row(
                      children: [

                        Text('تاريخ اصدار الهوية '),
                        Spacer(),
                        Icon(Icons.calendar_month_rounded),
                      ],
                    ),
                  ),
                  SizedBox(height: 16.0),

                  TextField(
                    controller: e12Controller,
                    textAlign: TextAlign.right,
                    style: GoogleFonts.cairo(
                      color: Color.fromRGBO(153, 153, 153, 1),
                      fontSize: 18,
                    ),
                    keyboardType: TextInputType.text,

                    decoration: InputDecoration(
                      labelText: '  جهة اصدار الهوية  ',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                      contentPadding: const EdgeInsets.all(10.0),

                    ),
                  ),

                  SizedBox(height: 16.0),

                  ElevatedButton(
                    onPressed: () => _selectDateDepart(context),
                    style: ElevatedButton.styleFrom(
                      primary: Color.fromRGBO(224, 224, 224, 1.0),
                      textStyle: GoogleFonts.cairo(
                        fontSize: 18,
                      ),
                      padding: const EdgeInsets.all(10.0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                    ),
                    child: Row(
                      children: [

                        Text('تاريخ الميلاد '),
                        Spacer(),
                        Icon(Icons.calendar_month_rounded),
                      ],
                    ),
                  ),
                  SizedBox(height: 16.0),
                  TextField(
                    controller: e14Controller,
                    textAlign: TextAlign.right,
                    style: GoogleFonts.cairo(
                      color: Color.fromRGBO(153, 153, 153, 1),
                      fontSize: 18,
                    ),
                    keyboardType: TextInputType.text,

                    decoration: InputDecoration(
                      labelText: '  محل الميلاد  ',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                      contentPadding: const EdgeInsets.all(10.0),

                      suffixIcon: Icon(Icons.add_home_rounded),
                    ),
                  ),


                  SizedBox(height: 16.0),
                  TextField(
                    controller: e15Controller,
                    textAlign: TextAlign.right,
                    style: GoogleFonts.cairo(
                      color: Color.fromRGBO(153, 153, 153, 1),
                      fontSize: 18,
                    ),
                    keyboardType: TextInputType.streetAddress,
                    decoration: InputDecoration(
                      labelText: '   العنوان  ',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                      contentPadding: const EdgeInsets.all(10.0),
                      suffixIcon: Icon(Icons.not_listed_location_rounded),
                    ),
                  ),


                  ElevatedButton(
                    onPressed: _submitForm,
                    child: Text('إرسال',
                      style: TextStyle(
                        fontWeight:
                        FontWeight.bold,
                        color: Colors.white,
                      ),),
                    style: ElevatedButton.styleFrom(
                      primary: Colors.green, // تعيين لون الخلفية إلى اللون الأخضر
                    ),
                  ),
                ],
              ),
            ),
          )),
    );
  }
}
