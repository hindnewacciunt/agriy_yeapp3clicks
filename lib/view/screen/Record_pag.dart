import 'package:agriy_yeapp3clicks/view/screen/Agry_prosseces.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'Page1.dart';
import 'Page2.dart';
//
// class Record_details extends StatefulWidget {
//   @override
//   _Record_detailsState createState() => _Record_detailsState();
// }

class Record_details extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var count;
    return Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.green,
            iconTheme: IconThemeData(color: Colors.white),
            titleSpacing: 10,
            // leading: Builder(
            //   builder: (BuildContext context) {
            //     return IconButton(
            //       icon: Icon(
            //         Icons.menu,
            //         color: Colors.white,
            //       ),
            //       onPressed: () {
            //         // Add the required action here
            //       },
            //     );
            //   },
            // ),
            title: Row(
              children: [
                Container(
                  width: 130,
                  height: 40,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: Offset(0, 2),
                      ),],
                    color: Colors.yellow[800],
                    shape: BoxShape.rectangle,
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: Icon(
                          Icons.person,
                          color: Colors.white,
                        ),
                        onPressed: () {
                          // Go to the user page
                        },
                      ),
                      Text("الحزم",
                        style: GoogleFonts.cairo(
                          color: Color.fromRGBO(255, 255, 255, 1.0),
                          fontSize: 14,fontWeight: FontWeight.bold,
                        ),

                      )
                    ],
                  ),

                ),



              ],
            ),
            actions: [
              IconButton(
                icon: Icon(
                  Icons.notifications,
                  color: Colors.white,
                ),
                onPressed: () {
                  // Go to the notifications page
                },
              ),
            ],
          ),
          body: Column(
        children: [
          //filter
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: DropdownButton<String>(
                  isExpanded: true,
                  items: [
                    DropdownMenuItem<String>(
                      value: 'قائمة 1',
                      child: Text('قائمة 1'),
                    ),
                    DropdownMenuItem<String>(
                      value: 'قائمة 2',
                      child: Text('قائمة 2'),
                    ),
                    // إضافة المزيد من القوائم المنسدلة حسب الحاجة
                  ],
                  onChanged: (value) {
                    // تعامل مع تغيير القيمة في القائمة المنسدلة
                  },
                  hint: Text(
                    'اختر القائمة',
                  ),
                  underline: SizedBox(),
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: DropdownButton<String>(
                  isExpanded: true,
                  items: [
                    DropdownMenuItem<String>(
                      value: 'قائمة 3',
                      child: Text('قائمة 3'),
                    ),
                    DropdownMenuItem<String>(
                      value: 'قائمة 4',
                      child: Text('قائمة 4'),
                    ),
                    // إضافة المزيد من القوائم المنسدلة حسب الحاجة
                  ],
                  onChanged: (value) {
                    // تعامل مع تغيير القيمة في القائمة المنسدلة
                  },
                  hint: Text(
                    'اختر القائمة',
                  ),
                  underline: SizedBox(),
                ),
              ),
              SizedBox(width: 16),
              ElevatedButton(
                onPressed: () {
                  // تعامل مع الضغط على زر الإضافة
                },
                child: Text('إضافة'),
              ),
            ],
          ),
          SizedBox(height: 16),
          SizedBox(height: 16),
          Expanded(
            child:Container(
              color: Colors.white,
              child:Card(
                elevation: 4, // ارتفاع البطاقة
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12), // نصف قطر الزوايا للبطاقة
                ),
                color: Colors.white,
                child: Column(
                  children: [
                    SizedBox(height: 15),
                    Container(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly, // محاذاة العمودين الثلاثة في المساحة المتساوية
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white, // لون الإطار الرمادي الفاتح
                                borderRadius: BorderRadius.circular(12), // نصف قطر الزوايا للإطار
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5), // لون الظل
                                    spreadRadius: 2, // نطاق الظل
                                    blurRadius: 14, // انتشار الظل
                                    offset: Offset(0, 2), // إزاحة الظل بالأفقي والرأسي
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: [
                                    Text(" التجهيز"), // النص الثابت في العمود الأول
                                    Image.asset("assets/images/logoagry.png", width: 32, height: 22), // الصورة في العمود الأول
                                    ElevatedButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (context) => Agry_prosseces()),
                                        );
                                        // تنفيذ الإجراء عند الضغط على الزر
                                      },
                                      child: Text("زر"),
                                      style: ElevatedButton.styleFrom(
                                        minimumSize: Size(100, 20), // حجم الزر المصغر
                                      ),
                                    ), // الزر في العمود الأول
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200, // لون الإطار الرمادي الفاتح
                                borderRadius: BorderRadius.circular(18), // نصف قطر الزوايا للإطار
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5), // لون الظل
                                    spreadRadius: 2, // نطاق الظل
                                    blurRadius: 14, // انتشار الظل
                                    offset: Offset(0, 2), // إزاحة الظل بالأفقي والرأسي
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: [
                                    Text("البذار"), // النص الثابت في العمود الثاني
                                    Image.asset("assets/images/logoagry.png", width: 32, height: 22), // الصورة في العمود الثاني
                                    ElevatedButton(
                                      onPressed: () {
                                        // تنفيذ الإجراء عند الضغط على الزر
                                      },
                                      child: Text("زر"),
                                      style: ElevatedButton.styleFrom(
                                        minimumSize: Size(100, 19), // حجم الزر المصغر
                                      ),
                                    ), // الزر في العمود الثاني
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200, // لون الإطار الرمادي الفاتح
                                borderRadius: BorderRadius.circular(18), // نصف قطر الزوايا للإطار
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5), // لون الظل
                                    spreadRadius: 2, // نطاق الظل
                                    blurRadius: 14, // انتشار الظل
                                    offset: Offset(0, 2), // إزاحة الظل بالأفقي والرأسي
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: [
                                    Text("  الري"), // النص الثابت في العمود الثالث
                                    Image.asset("assets/images/logoagry.png", width: 32, height: 22), // الصورة في العمود الثالث
                                    ElevatedButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (context) => Agry_prosseces()),
                                        );
                                        // تنفيذ الإجراء عند الضغط على الزر
                                      },
                                      child: Text("اضافة"),
                                      style: ElevatedButton.styleFrom(
                                        minimumSize: Size(100, 19), // حجم الزر المصغر
                                      ),
                                    ), // الزر في العمود الثالث
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    SizedBox(height: 15),
                    Container(


                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly, // محاذاة العمودين الثلاثة في المساحة المتساوية
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200, // لون الإطار الرمادي الفاتح
                              borderRadius: BorderRadius.circular(18), // نصف قطر الزوايا للإطار
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5), // لون الظل
                                  spreadRadius: 2, // نطاق الظل
                                  blurRadius: 14, // انتشار الظل
                                  offset: Offset(0, 2), // إزاحة الظل بالأفقي والرأسي
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                children: [
                                  Text("  التسميد"), // النص الثابت في العمود الأول
                                  Image.asset("assets/images/logoagry.png", width: 32, height: 22), // الصورة في العمود الأول
                                  ElevatedButton(
                                    onPressed: () {
                                      // تنفيذ الإجراء عند الضغط على الزر
                                    },
                                    child: Text("اضافة"),
                                    style: ElevatedButton.styleFrom(
                                      minimumSize: Size(100, 19), // حجم الزر المصغر
                                    ),
                                  ), // الزر في العمود الأول
                                ],
                              ),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200, // لون الإطار الرمادي الفاتح
                              borderRadius: BorderRadius.circular(18), // نصف قطر الزوايا للإطار
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5), // لون الظل
                                  spreadRadius: 2, // نطاق الظل
                                  blurRadius: 14, // انتشار الظل
                                  offset: Offset(0, 2), // إزاحة الظل بالأفقي والرأسي
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                children: [
                                  Text("  العمليات الاخرى"), // النص الثابت في العمود الثاني
                                  Image.asset("assets/images/logoagry.png", width: 32, height: 22), // الصورة في العمود الثاني
                                  ElevatedButton(
                                    onPressed: () {
                                      // تنفيذ الإجراء عند الضغط على الزر
                                    },
                                    child: Text("اضافة"),
                                    style: ElevatedButton.styleFrom(
                                      minimumSize: Size(100, 19), // حجم الزر المصغر
                                    ),
                                  ), // الزر في العمود الثاني
                                ],
                              ),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200, // لون الإطار الرمادي الفاتح
                              borderRadius: BorderRadius.circular(18), // نصف قطر الزوايا للإطار
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5), // لون الظل
                                  spreadRadius: 2, // نطاق الظل
                                  blurRadius: 14, // انتشار الظل
                                  offset: Offset(0, 2), // إزاحة الظل بالأفقي والرأسي
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                children: [
                                  Text("الحصاد"), // النص الثابت في العمود الثالث
                                  Image.asset("assets/images/logoagry.png", width: 32, height: 22), // الصورة في العمود الثالث
                                  ElevatedButton(
                                    onPressed: () {
                                      // تنفيذ الإجراء عند الضغط على الزر
                                    },
                                    child: Text("اضافة"),
                                    style: ElevatedButton.styleFrom(
                                      minimumSize: Size(100, 19), // حجم الزر المصغر
                                    ),
                                  ), // الزر في العمود الثالث
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 15),
                    Container(


                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly, // محاذاة العمودين الثلاثة في المساحة المتساوية
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200, // لون الإطار الرمادي الفاتح
                              borderRadius: BorderRadius.circular(18), // نصف قطر الزوايا للإطار
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5), // لون الظل
                                  spreadRadius: 2, // نطاق الظل
                                  blurRadius: 14, // انتشار الظل
                                  offset: Offset(0, 2), // إزاحة الظل بالأفقي والرأسي
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                children: [
                                  Text("  الافات الزراعية"), // النص الثابت في العمود الأول
                                  Image.asset("assets/images/logoagry.png", width: 32, height: 22), // الصورة في العمود الأول
                                  ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (context) => Agry_prosseces()),
                                      );// تنفيذ الإجراء عند الضغط على الزر
                                    },
                                    child: Text("اضافة"),
                                    style: ElevatedButton.styleFrom(
                                      minimumSize: Size(100, 19), // حجم الزر المصغر
                                    ),
                                  ), // الزر في العمود الأول
                                ],
                              ),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200, // لون الإطار الرمادي الفاتح
                              borderRadius: BorderRadius.circular(18), // نصف قطر الزوايا للإطار
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5), // لون الظل
                                  spreadRadius: 2, // نطاق الظل
                                  blurRadius: 14, // انتشار الظل
                                  offset: Offset(0, 2), // إزاحة الظل بالأفقي والرأسي
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                children: [
                                  Text("المشتريات "), // النص الثابت في العمود الثاني
                                  Image.asset("assets/images/logoagry.png", width: 32, height: 22), // الصورة في العمود الثاني
                                  ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (context) => Agry_prosseces()),
                                      );   // تنفيذ الإجراء عند الضغط على الزر
                                    },
                                    child: Text("اضافة"),
                                    style: ElevatedButton.styleFrom(
                                      minimumSize: Size(100, 19), // حجم الزر المصغر
                                    ),
                                  ), // الزر في العمود الثاني
                                ],
                              ),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200, // لون الإطار الرمادي الفاتح
                              borderRadius: BorderRadius.circular(18), // نصف قطر الزوايا للإطار
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5), // لون الظل
                                  spreadRadius: 2, // نطاق الظل
                                  blurRadius: 14, // انتشار الظل
                                  offset: Offset(0, 2), // إزاحة الظل بالأفقي والرأسي
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                children: [
                                  Text("العمالة الدائمة"), // النص الثابت في العمود الثالث
                                  Image.asset("assets/images/logoagry.png", width: 32, height: 22), // الصورة في العمود الثالث
                                  ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (context) => Agry_prosseces()),
                                      );
                                    },
                                    child: Text("اضافة"),
                                    style: ElevatedButton.styleFrom(
                                      minimumSize: Size(100, 19), // حجم الزر المصغر
                                    ),
                                  ), // الزر في العمود الثالث
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),


                  ],
                ),
              ))),


        ],
      ),
          bottomNavigationBar: CurvedNavigationBar(
            backgroundColor: Colors.green,
            color: Colors.white,
            onTap: (index) {
              if (index == 0) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Page1()),
                );
              } else if (index == 1) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Page1()),
                ); // افعل شيئًا عند النقر على الرمز الثاني
              } else if (index == 2) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Page1()),
                );
              } else if (index == 3) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Page1()),
                );
              } else if (index == 4) {
                // افعل شيئًا عند النقر على الرمز الخامس
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Page2()),
                );
              }
            },
            items: <Widget>[
              Image.asset('assets/images/1.png', width: 44, height: 44),
              Image.asset('assets/images/img_nav_16x18.png', width: 24, height: 24),
              Image.asset('assets/images/img_nav_1.png', width: 24, height: 24),
              Image.asset('assets/images/img_nav_20x20.png', width: 24, height: 24),
              Image.asset('assets/images/img_user_1.png', width: 24, height: 24),
            ],
          ),
    ));
  }
}