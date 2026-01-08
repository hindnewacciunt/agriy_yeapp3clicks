import 'dart:convert';

import 'package:agriy_yeapp3clicks/models/server.dart';
import 'package:agriy_yeapp3clicks/view/widget/main_agry_Asol/Building_asol_widget.dart';
import 'package:agriy_yeapp3clicks/view/widget/main_agry_Asol/Tool_asol_widget.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/src/material/date_picker_theme.dart';
import '../widget/Farm_widget.dart';
import '../widget/main_agry_Asol/Abaar_asol_widget.dart';
import '../widget/main_agry_Asol/Other_asol_widget.dart';
import '../widget/main_agry_Asol/land_asol_widget.dart';
import '../widget/main_agry_Asol/worker_widget_asl.dart';
import 'Page2.dart';
import 'package:sqflite/sqflite.dart';
import 'package:http/http.dart' as http;
class CreateFarm extends StatefulWidget {
  const CreateFarm({Key? key}) : super(key: key);
  @override
  _CreateFarmState createState() => _CreateFarmState();
}

class _CreateFarmState extends State<CreateFarm>  with SingleTickerProviderStateMixin{
  DateTime selectedDateDepart = DateTime.now();
  TextEditingController e2Controller = TextEditingController();
  TextEditingController e5Controller = TextEditingController(text: '3');
  TextEditingController e6Controller = TextEditingController();
  TextEditingController e7Controller = TextEditingController();
  TextEditingController e9Controller = TextEditingController();
  TextEditingController e10Controller = TextEditingController();
  TextEditingController e11Controller = TextEditingController();
  TextEditingController e12Controller = TextEditingController();
  TextEditingController e13Controller = TextEditingController();
  TextEditingController e16Controller = TextEditingController();
  TextEditingController e17Controller = TextEditingController();
  List<String> options = <String>['اليمن ', 'الحزم', 'الجوف','المنطقة'];
  String dropdownValue = 'المنطقة';

  int _currentTabIndex = 0;
  bool _showTabs = false;
  final List<String> _tabs = [
    'الاراضي',
    'الأربار',
    'المعدات',
    'المباني',
    'العمالة',
    'أدوات أخرى',
  ];
  //
  // final List<Widget> _forms = [
  //   // قم بتعريف نماذج الإدخال لكل تبويب هنا
  //   // مثال:
  //   Form(
  //     child: Column(
  //       children: [
  //         TextField(
  //           decoration: InputDecoration(
  //             labelText: 'اسم الأرض',
  //           ),
  //         ),
  //         // أضف حقول إضافية حسب الحاجة
  //         ElevatedButton(
  //           onPressed: () {
  //             // اكتب الكود الذي يتم تنفيذه عند الضغط على زر التالي هنا
  //             // يمكنك استخدام قيمة _currentTabIndex لتحديد العملية المناسبة بناءً على التبويب الحالي
  //           },
  //           child: Text('التالي'),
  //         ),
  //       ],
  //     ),
  //   ),
  //   // أضف نماذج الإدخال للتصنيفات الأخرى هنا
  // ];
  String selectedValue = 'مالك المزرعة';
  List<String> dropdownItems = [];
  Future<void> fetchData() async {
    final response = await http.get(Uri.parse('https://api.yemaneat.com/drop_farmer.php'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setState(() {
        dropdownItems = List<String>.from(data['entities']);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchData();
    e9Controller.addListener(updateSelectedValue);
  }

  void updateSelectedValue() {
    setState(() {
      selectedValue = e9Controller.text;
    });
  }
  Future<void> _submitForm() async {
    String e2Value = e2Controller.text;
    String e5Value = e5Controller.text;
    String e7Value = e6Controller.text;
    String e8Value = e7Controller.text;
    String e9Value = e9Controller.text;
    String e10Value = e10Controller.text;
    String e11Value = e11Controller.text;
    String e12Value = e12Controller.text;
    String e13Value = e13Controller.text;
    String e14Value = e16Controller.text;
    String e15Value = e17Controller.text;
    var url = Uri.parse('https://api.yemaneat.com/Create_farm.php');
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
    late TabController _tabController;
    @override
    void dispose() {
      _tabController.dispose();
      super.dispose();
    }
    @override
    void initState() {
      super.initState();
      _tabController = TabController(length: 5, vsync: this);
    }
    int count = 0;
    int idcount = 0;
    List ldata = [];
    List lid = [];
    return Directionality(
        textDirection: TextDirection.rtl,
        child:Scaffold(

      appBar:AppBar(

        title: Text('مزرعة جديدة'),
        // leading: Icon(Icons.menu),
        actions: [
          Icon(Icons.location_city),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Icon(Icons.search),
          ),
          Icon(Icons.more_vert),
        ],
        iconTheme: IconThemeData(color: Colors.white),

        backgroundColor: Colors.green[500],
      ),
      endDrawer: Drawer(
        child: ListView(
          children: [
            ListTile(
              leading: Icon(Icons.person),
              title: Text('البروفايل'),
              onTap: () {
                // إجراء عند النقر على البروفايل
              },
            ),
            ListTile(
              leading: Icon(Icons.list),
              title: Text('السجلات الزراعية'),
              onTap: () {
                // إجراء عند النقر على السجلات الزراعية
              },
            ),
            ListTile(
              leading: Icon(Icons.email),
              title: Text('تواصل معنا'),
              onTap: () {
                // إجراء عند النقر على تواصل معنا
              },
            ),
            ListTile(
              leading: Icon(Icons.support),
              title: Text('الدعم'),
              onTap: () {
                // إجراء عند النقر على الدعم
              },
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('الإعدادات'),
              onTap: () {
                // إجراء عند النقر على الإعدادات
              },
            ),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('تسجيل الخروج'),
              onTap: () {
                // إجراء عند النقر على تسجيل الخروج
              },
            ),
          ],
        ),
      ),

      body: Column(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  const SizedBox(height: 20),
                  TextField(
                    controller: e2Controller,
                    textAlign: TextAlign.end,
                    style: GoogleFonts.cairo(
                        color: Color.fromRGBO(153, 153, 153, 1),
                        fontSize: 18),
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      labelText: 'اسم المزرعة',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                      contentPadding: const EdgeInsets.all(10.0),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                    child:      DropdownButton<String>(
                      value: dropdownValue,
                      onChanged: (newValue) {
                        setState(() {
                          dropdownValue = newValue!;
                        });
                      },
                      selectedItemBuilder: (BuildContext context) {
                        return options.map((String value) {
                          return Text(
                            dropdownValue,
                            style: TextStyle(color: Colors.black),
                          );
                        }).toList();
                      },
                      items: options.map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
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
                    child:    DropdownButton<String>(
                      value: selectedValue,
                      onChanged: (newValue) {
                        setState(() {
                          selectedValue = newValue!;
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

                  SizedBox(height: 10),
                  TextField(
                    controller: e17Controller,
                    textAlign: TextAlign.end,
                    style: GoogleFonts.cairo(
                        color: Color.fromRGBO(153, 153, 153, 1),
                        fontSize: 18),
                    decoration: InputDecoration(
                      labelText: 'رقم الهاتف',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                      contentPadding: const EdgeInsets.all(10.0),
                    ),
                  ),

                  SizedBox(height: 10),
                  TextField(
                    controller: e16Controller,
                    textAlign: TextAlign.end,
                    style: GoogleFonts.cairo(
                        color: Color.fromRGBO(208, 208, 208, 1.0),
                        fontSize: 18),
                    decoration: InputDecoration(
                      labelText: 'المهندس المشرف ',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                      contentPadding: const EdgeInsets.all(10.0),
                    ),
                  ),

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
                        'اضافة مزرعة',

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

          ElevatedButton(
            onPressed: () {
              setState(() {
                _showTabs = !_showTabs;
              });
            },
            child: Text(_showTabs ? ' اضافة بدون اصول' : ' اضافة اصول للمزرعة'),
          ),
          if (_showTabs)
            Expanded(
              child: DefaultTabController(
                length: 6, // عدد التابات
                child: Column(
                  children: [
                    TabBar(
                      tabs: [
                        Tab(text: 'الأراضي'),
                        Tab(text: 'الابار'),
                        Tab(text: 'المعدات'),
                        Tab(text: 'المباني'),
                        Tab(text: 'العمالة'),
                        Tab(text: 'اخرى'),
                      ],
                    ),
                    Expanded(
                      child: TabBarView(
                        children: [
                          // Center(child: Text('محتوى الارض')),
                          SingleChildScrollView(
                            child: Land_Asol_Widget(),
                          ),
                         // Center(child: Text('محتوى الأربار')),
                          SingleChildScrollView(
                            child: Abaar_asol_Widget(),
                          ),
                          // Center(child: Text('محتوى المعدات')),
                          SingleChildScrollView(
                            child:Tool_asol_Widget(),
                          ),
                          // Center(child: Text('محتوى المباني')),
                          SingleChildScrollView(
                            child: Building_asol_Widget(),
                          ),
                          // Center(child: Text('محتوى العمالة')),
                          SingleChildScrollView(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                           child: WorkerWidget(),
                            ),
                          ),
                          // Center(child: Text('محتوى اصول اخرى')),
                          SingleChildScrollView(
                            child: Other_asol_widget(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
      ),


    );
  }
}