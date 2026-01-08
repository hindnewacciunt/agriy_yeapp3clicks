import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import '../widget/agryi_prosseces/Cropper_widget.dart';
import '../widget/agryi_prosseces/Dunging_widget.dart';
import '../widget/agryi_prosseces/Irrigation_widget.dart';
import '../widget/agryi_prosseces/Seeding_widget.dart';
import '../widget/agryi_prosseces/Setup_land_widget.dart';
import 'Page2.dart';
import 'Record_pag.dart';
class FormPage extends StatefulWidget {
  @override
  _FormPageState createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  DateTime selectedDateDepart = DateTime.now();
  bool _showTabs = false;
  final List<String> _tabs = [
  ('التجهيز'),
  ( 'البذار'),
  ( 'الري'),
  ( 'التسميد'),
  ( 'عمليات اخرى'),
  ];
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

  Future<void> _submitForm() async {
    String maa1 =maa1Controller.text;
    String maa2 = maa2Controller.text;
    String maa3 = maa3Controller.text;
    String maa4 = maa4Controller.text;
    String maa5 =maa5Controller.text;
    String maa6 = maa6Controller.text;
    String maa7 = maa7Controller.text;
    String maa8 = maa8Controller.text;
    String maa9 = maa9Controller.text;
    String maa10 = maa10Controller.text;
    String e6 = e6Controller.text;

    var url = Uri.parse('https://api.yemaneat.com/main_agri_act.php');
    var response = await http.post(url, body: {

      'maa1': maa1,
      'maa1': maa2,
      'maa1': maa3,
      'maa1': maa4,
      'maa1': maa5,
      'maa1': maa6,
      'maa1': maa7,
      'maa1': maa8,
      'maa1': maa9,
      'maa1': maa10,
      'e6': e6Controller,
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
                      builder: (context) => Record_details(),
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
  void initState() {
    super.initState();
    fetchData();
    fetchFarmData();
    fetchLocData();// جلب البيانات عند تهيئة الصفحة
  }
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child:Scaffold(

          appBar:AppBar(

            title: Text('سجل زراعي  جديد', style: TextStyle(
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
          body: Center(
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.all(16.0),
                  child: SingleChildScrollView(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            //
                            // const SizedBox(height: 20),
                            // TextField(
                            //   enabled: false,
                            //   controller: maa1Controller,
                            //   textAlign: TextAlign.end,
                            //   style: GoogleFonts.cairo(
                            //       color: Color.fromRGBO(153, 153, 153, 1),
                            //       fontSize: 18),
                            //   keyboardType: TextInputType.number,
                            //   decoration: InputDecoration(
                            //     labelText: 'الرقم ',
                            //     border: OutlineInputBorder(
                            //       borderRadius: BorderRadius.circular(5.0),
                            //     ),
                            //     contentPadding: const EdgeInsets.all(10.0),
                            //     fillColor: Colors.grey,
                            //   ),
                            //
                            // ),
                            const SizedBox(height: 10),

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


                            SizedBox(height: 10),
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

                                  Text('تاريخ السجل   '),
                                  Spacer(),
                                  Icon(Icons.calendar_month_rounded),
                                ],
                              ),
                            ),
                            SizedBox(height: 10),
                            TextField(

                              controller: maa5Controller,
                              textAlign: TextAlign.end,
                              style: GoogleFonts.cairo(
                                  color: Color.fromRGBO(153, 153, 153, 1),
                                  fontSize: 18),
                              decoration: InputDecoration(
                                labelText: 'ملاحظات',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(5.0),
                                  borderSide: BorderSide(
                                    color: Colors.white, // لون الحدود
                                    width: 1.0, // عرض الحدود
                                  ),
                                ),
                                contentPadding: const EdgeInsets.all(10.0),
                                filled: true,
                                fillColor: Colors.grey[200],
                              ),
                            ),

                            SizedBox(height: 10),

                            const SizedBox(height: 10),
                            ElevatedButton(
                              onPressed: () {
                                _submitForm();
                              },
                              style: ElevatedButton.styleFrom(
                                primary: Colors.green, // تعيين لون الخلفية إلى اللون الأخضر
                              ),
                              child: Container(
                                alignment: Alignment.center,
                                height: 54,
                                child: const Text(
                                  'اضافة سجل',

                                  style: TextStyle(
                                    fontSize: 25,
                                    color: Colors.white,
                                  ),

                                ),

                              ),

                            ),
                            const SizedBox(height: 10),
                          ],
                        ),
                      ),

                    ),

                  ),

                ),
                ElevatedButton(
                  onPressed: () {
                    // setState(() {
                    //   _showTabs = !_showTabs;
                    // });
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Record_details()),
                    );
                  },
                  child: Text(_showTabs ? ' اضافة بدون عمليات السجل ' : ' اضافة عملية '),
                ),
                if (_showTabs)
                  Expanded(
                    child: DefaultTabController(
                      length: 5, // عدد التابات
                      child: Column(
                        children: [
                          TabBar(
                            tabs: [
                              Tab(text: 'التجهيز'),
                              Tab(text: 'البذار'),
                              Tab(text: 'الري'),
                              Tab(text: 'التسميد'),
                              Tab(text: 'عمليات اخرى'),

                            ],
                          ),
                          Expanded(
                            child: TabBarView(
                              children: [
                                // Center(child: Text('محتوى التجهيز')),
                                SingleChildScrollView(
                                  child: Setup_land_widget(),
                                ),
                                // Center(child: Text('محتوى البذار')),
                                SingleChildScrollView(
                                  child: Seeding_widget(),
                                ),
                                // Center(child: Text('محتوى الري')),
                                SingleChildScrollView(
                                  child:Irrigation_widget(),
                                ),
                                // Center(child: Text('محتوى التسميد')),
                                SingleChildScrollView(
                                  child: Dunging_widget(),
                                ),
                                // Center(child: Text('محتوى الحصاد')),
                                SingleChildScrollView(
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Cropper_widget(),
                                  ),
                                ),
                                // Center(child: Text('محتوى اصول اخرى')),

                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

              ],
            ),
          )




      ),
    );
  }
}