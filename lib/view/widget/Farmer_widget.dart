import 'dart:convert';
import 'package:agriy_yeapp3clicks/view/screen/FormPage_create_record.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'package:mysql1/mysql1.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
// import 'package:agriy_yeapp3clicks/Page1.dart';
import 'package:http/http.dart' as http;
import '../screen/Create_farm.dart';
import '../widget/drawer.dart';

class Farmer_widget extends StatefulWidget {

  Farmer_widget farmerHistoryInfo;

  Farmer_widget(this.farmerHistoryInfo);
  @override
  int count=0;
  int idcount = 0;
  List ldata = [];
  List lid = [];
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 0),
              child: IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CreateFarm()),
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
          ],
        ),
        Expanded(
          child: ListView.builder(
            itemCount: count,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(top: 9, left: 9, right: 9),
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
                    padding: EdgeInsets.all(8),
                    child: ListTile(
                      tileColor: Colors.grey[100],
                      subtitle: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                width: MediaQuery.of(context).size.width / 3,
                                padding: EdgeInsets.only(bottom: 8),
                                child: Text(
                                  'الاسم : ${ldata[index]["e2"]}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Container(
                                width: MediaQuery.of(context).size.width / 3,
                                padding: EdgeInsets.only(bottom: 6),
                                child: Text(
                                  'الموبايل : ${ldata[index]["e8"]}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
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
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    throw UnimplementedError();
  }
}