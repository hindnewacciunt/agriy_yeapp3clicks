import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:google_fonts/google_fonts.dart';

import '../../screen/FormPage_create_record.dart';
import '../../screen/Record_EditPage.dart';
import '../../screen/Record_pag.dart';
class Record_widget_display extends StatefulWidget {
  @override
  State<Record_widget_display> createState() => _Record_widget_displayState();
}

class _Record_widget_displayState extends State<Record_widget_display> {
  TabController? _tabController;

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
    get_ids();
    get_entites();
    fetchFarmData();
    // TODO: implement initState
    super.initState();
  }
  Future<void> showDeleteConfirmationDialog(BuildContext context) async {
    bool confirmDelete = await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('تأكيد الحذف'),
          content: Text('هل أنت متأكد أنك تريد حذف الصفوف؟'),
          actions: [
            TextButton(
              child: Text('لا'),
              onPressed: () {
                Navigator.of(context).pop(false); // إغلاق الحوار وإرجاع قيمة خاطئة
              },
            ),
            TextButton(
              child: Text('نعم'),
              onPressed: () {
                Navigator.of(context).pop(true); // إغلاق الحوار وإرجاع قيمة صحيحة
              },
            ),
          ],
        );
      },
    );

    if (confirmDelete == true) {
      try {
        final response = await http.get(Uri.parse('https://api.yemaneat.com/delete_record.php'));
        if (response.statusCode == 200) {
          print('تم حذف الصفوف بنجاح.');
        } else {
          print('فشلت عملية الحذف.');
        }
      } catch (e) {
        print('حدث خطأ أثناء الاتصال بالخادم.');
      }
    }
  }

  int _currentIndex = 0;
  int selectedpage =0;
  final data = {} ;
  int count=0;
  int idcount = 0;
  List ldata = [];
  List lid = [];


  void get_entites()async{
    var url = Uri.parse("https://api.yemaneat.com/getentites.php");
    var headers = {
      'Accept': '*/*'
    };
    var request = http.MultipartRequest('POST', url);
    request.headers.addAll(headers);
    var res = await request.send();
    var response = await http.Response.fromStream(res);
    count = jsonDecode(response.body).length;
    ldata.clear();
    for(int i = 0 ; i< count ; i++){
      //data.addAll(jsonDecode(response.body)[i]);



      ldata.add(jsonDecode(response.body)[i]);


    }

    print(ldata[1]["e24"]);
    setState(() {

    });
    //data.addAll(jsonDecode(response.body)[0]);
    // print(data["e7"]);
    //String? test = data["e7"];
    // print(test);
    //print(jsonDecode(response.body)[0]["e1"]);
  }
  void get_ids()async{
    var url = Uri.parse("https://api.yemaneat.com/getid.php");
    var headers = {
      'Accept': '*/*'
    };
    var request = http.MultipartRequest('POST', url);
    request.headers.addAll(headers);
    var res = await request.send();
    var response = await http.Response.fromStream(res);
    idcount= jsonDecode(response.body).length;
    lid.clear();
    for(int i = 0 ; i< idcount ; i++){
      //data.addAll(jsonDecode(response.body)[i]);



      lid.add(jsonDecode(response.body)[i]);


    }
    //print(lid[1]["e24"]);
    //data.addAll(jsonDecode(response.body)[0]);
    // print(data["e7"]);
    //String? test = data["e7"];
    // print(test);
    //print(jsonDecode(response.body)[0]["e1"]);
  }
  @override
  Widget build(BuildContext context) {
    // Center(child: Text('محتوى السجلات ')),
    return
      Column(
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 0),
                child: IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => FormPage()),
                    );
                  },
                  icon: Container(
                    width: 120,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black,
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.add, color: Colors.white),
                            SizedBox(width: 2),
                            // Text(
                            //   'إضافة جديد',
                            //   style: TextStyle(color: Colors.white),
                            // ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Spacer(),
              Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: DropdownButton(
                  items: [
                    DropdownMenuItem(
                      value: ' المزرعة الاولى',
                      child: Text(' المزرعة الولى '),
                    ),
                    DropdownMenuItem(
                      value: 'Option 2',
                      child: Text('المزرعة2'),
                    ),
                    DropdownMenuItem(
                      value: 'Option 3',
                      child: Text('المزرعة 3'),
                    ),
                  ],
                  onChanged: (value) {
                    // معالجة تغيير القيمة في القائمة المنسدلة
                    // يمكنك تحديد وظيفة لهنا
                  },
                  hint: Text('  المزرعة '),
                ),
              ),
              // إضافة فضاء مرن بين DropdownButton وIconButton

            ],
          ),
          Expanded(
            child: ListView.builder(
                itemCount: count,
                itemBuilder: (context, maa1) {
                  return Padding(
                    padding: EdgeInsets.only(
                        top: 9, left: 9, right: 9),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            spreadRadius: 2,
                            blurRadius: 5,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),

                      child: Padding(
                        padding: EdgeInsets.all(1),
                        child: ListTile(
                            tileColor: Colors.grey[100],
                            subtitle: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment
                                      .spaceBetween,
                                  children: [
                                    Container(
                                      width: MediaQuery.of(
                                          context)
                                          .size
                                          .width /
                                          3,
                                      padding:
                                      EdgeInsets.only(
                                          bottom: 6),
                                      child: Text(
                                        'المزرعة : ${ldata[maa1]["e2"]}',
                                        style: TextStyle(
                                          fontWeight:
                                          FontWeight
                                              .bold,
                                        ),
                                      ),
                                    ),
                                    //SizedBox(width: 60),
                                    Container(
                                      width: MediaQuery.of(
                                          context)
                                          .size
                                          .width /
                                          3,
                                      padding:
                                      EdgeInsets.only(
                                          bottom: 8),
                                      child: Text(
                                        'المساحة  : ${ldata[maa1]["e16"]}',
                                        style: TextStyle(
                                          fontWeight:
                                          FontWeight
                                              .bold,
                                        ),
                                      ),
                                    ),

                                    PopupMenuButton(
                                      itemBuilder: (context) => [
                                        PopupMenuItem(
                                          child: ListTile(
                                            leading: Icon(Icons.info),
                                            title: Text('معلومات'),
                                            onTap: () {
                                              // إجراء يتم تنفيذه عند النقر على رابط المعلومات
                                            },
                                          ),
                                        ),
                                        PopupMenuItem(
                                          child: ListTile(
                                            leading: Icon(Icons.edit),
                                            title: Text('تعديل'),
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(builder: (context) => Record_EditPage(
                                                  maa1: maa1,
                                                  maa2: ldata,
                                                )),
                                              );
                                              // إجراء يتم تنفيذه عند النقر على رابط التعديل
                                            },
                                          ),
                                        ),
                                        PopupMenuItem(
                                          child: ListTile(
                                            leading: Icon(Icons.delete),
                                            title: Text('حذف'),
                                            onTap: () {
                                              // إجراء يتم تنفيذه عند النقر على رابط الحذف
                                            },
                                          ),
                                        ),
                                      ],
                                    ),

                                  ],
                                ),
                                Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment
                                      .spaceBetween,
                                  children: [
                                    Container(
                                      width: MediaQuery.of(
                                          context)
                                          .size
                                          .width /
                                          3,
                                      padding:
                                      EdgeInsets.only(
                                          bottom: 6),
                                      child: Text(
                                        'رقم السجل : ${ldata[maa1]["e7"]}',
                                        style: TextStyle(
                                          fontWeight:
                                          FontWeight
                                              .bold,
                                        ),
                                      ),
                                    ),
                                    //SizedBox(width: 60),
                                    Container(
                                      width: MediaQuery.of(
                                          context)
                                          .size
                                          .width /
                                          3,
                                      padding:
                                      EdgeInsets.only(
                                          bottom: 8),
                                      child: Text(
                                        'نوع الارض : ${ldata[maa1]["e11"]}',
                                        style: TextStyle(
                                          fontWeight:
                                          FontWeight
                                              .bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            )),
                      ),
                    ),
                  );
                }),
          ),
        ],
      );
  }
}