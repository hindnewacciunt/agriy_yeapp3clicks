import 'dart:convert';
import 'package:agriy_yeapp3clicks/view/screen/Agry_prosseces.dart';
import 'package:agriy_yeapp3clicks/view/screen/FormPage_create_record.dart';
import 'package:agriy_yeapp3clicks/view/screen/Record_pag.dart';
import 'package:agriy_yeapp3clicks/view/widget/Display_widget/Guidance_widget_display.dart';
import 'package:flutter/gestures.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'package:mysql1/mysql1.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
// import 'package:agriy_yeapp3clicks/Page1.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import '../widget/Display_widget/Farm_widget_display.dart';
import '../widget/Display_widget/Farmer_widget_display.dart';
import '../widget/Display_widget/Record_widget_display.dart';
import '../widget/Farmer_widget.dart';
import '../widget/agryi_prosseces/Add_cost_Setupprosseces.dart';
import '../widget/drawer.dart';
import 'Create_farm.dart';
import 'Create_farmer.dart';
import 'EditFarmer.dart';
import 'Page1.dart';
import 'details.dart';
import 'package:agriy_yeapp3clicks/view/widget/Farmer_widget.dart';
import 'land_alloce.dart';
import 'login_screen.dart';
class Page2 extends StatefulWidget {
  @override
  State<Page2> createState() => _Page2State();
}
class _Page2State extends State<Page2> {
  // Farmer_widget farmerHistoryInfo;
  // _Page2State(this.farmerHistoryInfo);
  TabController? _tabController;
  @override
  void initState() {
    get_ids();
    get_entites();
    // TODO: implement initState
    super.initState();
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

    const drawerHeader = UserAccountsDrawerHeader(
      accountName: Text(
        'User Name',
      ),
      accountEmail: Text(
        'boltuix@gmail.com',
      ),
      currentAccountPicture: CircleAvatar(
        backgroundImage: AssetImage('assets/images/1.png'),
      ),
      decoration: BoxDecoration(
        color: Colors.green,
      ),
    );
    final drawerItems = ListView(
      children: [
        drawerHeader,
        ListTile(
          title: const Text(
            'الاشعارات',
          ),
          leading: const Icon(Icons.notifications_active_rounded),
          onTap: () {
            // When the user taps on this item, close the drawer.
            Navigator.pop(context);
          },
        ),
        ListTile(
          title: const Text(
            'المحادثات',
          ),
          leading: const Icon(Icons.comment),
          onTap: () {
            // When the user taps on this item, close the drawer.
            Navigator.pop(context);
          },
        ),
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
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Agry_prosseces()),
            );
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
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Record_details()),
            );
            // إجراء عند النقر على الإعدادات
          },
        ),  ListTile(
          leading: Icon(Icons.settings),
          title: Text('تخصيص اراضي '),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Land_alloces()),
            );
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

        Row(
          children: [
            SizedBox(width: 29),
            RichText(
                text: TextSpan(children: [
                  TextSpan(
                      style: GoogleFonts.cairo(
                          fontSize: 14, color: Colors.green),
                      text: "تصميم وتطوير ",
                      recognizer: TapGestureRecognizer()
                        ..onTap = () async {
                          var url = "threeclicks-ye.com";
                          if (await canLaunch(url)) {
                            await launch(url);
                          } else {
                            throw 'Could not launch $url';
                          }
                        }),
                ])),
            Padding(
              padding: const EdgeInsets.only(right: 28.0,bottom: 12),
              child: Column(
                children: [
                  Center(
                    // child: Padding(
                    //   padding: EdgeInsets.only(top: 12.0, bottom: 0.0),
                    child: GestureDetector(
                      child: Image.asset(
                        'assets/images/3clic.png',
                        // On click should redirect to an URL
                        width: 40.0,
                        height: 40.0,
                        fit: BoxFit.contain,
                      ),
                    ),
                    // ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
          ],
        ),

      ],
    );

    if(ldata.isEmpty||lid.isEmpty){
      return Directionality(
          textDirection: TextDirection.rtl,
          child:
          Scaffold(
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

            drawer: Drawer(
              child: ListView(
                children: [

                ],
              ),
            ),
            body: Center(
              child: Container(
                width: 150,
                height: 150,
                child: LoadingIndicator(
                  colors: [Colors.blue,Colors.green,Colors.red],
                  indicatorType: Indicator.ballRotateChase,
                  strokeWidth: 3,
                  pause: false,
                  // pathBackgroundColor: Colors.black45,
                ),
              ),
            ),
          ));
    }
    else{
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
                Expanded(
                  child: DefaultTabController(
                    length: 4, // تم تعديل القيمة إلى 5 بدلاً من 6
                    child: Column(
                      children: [
                        TabBar(
                          tabs: [
                            Tab(
                              child: Text(
                                'المزارعين',
                                style: GoogleFonts.cairo(
                                  color: Color.fromRGBO(153, 153, 153, 1),
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Tab(
                              child: Text(
                                'المزارع',
                                style: GoogleFonts.cairo(
                                  color: Color.fromRGBO(153, 153, 153, 1),
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Tab(
                              child: Text(
                                'السجلات',
                                style: GoogleFonts.cairo(
                                  color: Color.fromRGBO(153, 153, 153, 1),

                                  fontSize: 14,
                                ),
                              ),
                            ),
                            Tab(
                              child: Text(
                                'الارشاد',
                                // style: GoogleFonts.cairo(
                                //   color: Color.fromRGBO(153, 153, 153, 1),
                                //   fontSize: 16,
                                //   fontWeight: FontWeight.bold,
                                // ),
                              ),
                            ),
                            // Tab(
                            //   child:
                            //   Text(
                            //     'المعالم',
                            //     // style: GoogleFonts.cairo(
                            //     //   color: Color.fromRGBO(153, 153, 153, 1),
                            //     //   fontSize: 14,fontWeight: FontWeight.bold,
                            //     // ),
                            //   ),
                            // ),




                          ],
                        ),
                        Expanded(
                          child: TabBarView(
                            children: [
                              //المزارعين
                              Farmer_widget_display(),
                              //المزارع

                              Farm_widget_display(),
                              //السجلات
                              Record_widget_display(),
                              //الارشاد
                             Guidance_widget_display(),
                              //المعالم
                              // ListView.builder(
                              //     itemCount: idcount,
                              //     itemBuilder:(context,index){
                              //       return Padding(
                              //         padding: EdgeInsets.only(top: 9, left: 9, right: 9),
                              //         child: Container(
                              //           decoration: BoxDecoration(
                              //             border: Border.all(
                              //               color: Colors.white,
                              //               width: 1.0,
                              //             ),
                              //             boxShadow: [
                              //               BoxShadow(
                              //                 color: Colors.white38.withOpacity(0.5),
                              //                 spreadRadius: 2,
                              //                 blurRadius: 5,
                              //                 offset: Offset(0, 3),
                              //               ),
                              //             ],
                              //             borderRadius: BorderRadius.circular(4),
                              //           ),
                              //           child: Padding(
                              //             padding: EdgeInsets.all(8),
                              //             child: ListTile(
                              //                 tileColor: Colors.grey[100],
                              //
                              //                 subtitle: Column(
                              //                   children: [
                              //                     Row(
                              //                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              //                       children: [
                              //                         Container(
                              //                           //   width: MediaQuery.of(context).size.width/3,
                              //                           padding: EdgeInsets.only(bottom: 6),
                              //                           child: Text(
                              //                             'id16 : ${lid[index]["e2"]}',
                              //                             style: TextStyle(
                              //                               fontWeight: FontWeight.bold,
                              //                             ),
                              //                           ),
                              //                         ),
                              //                         //SizedBox(width: 60),
                              //                         Container(
                              //                           //  width: MediaQuery.of(context).size.width/3,
                              //                           padding: EdgeInsets.only(bottom: 8),
                              //                           child: Text(
                              //                             'id3 : ${lid[index]["id3"]}',
                              //                             style: TextStyle(
                              //                               fontWeight: FontWeight.bold,
                              //                             ),
                              //                           ),
                              //                         ),
                              //                         Container(
                              //                           //  width: MediaQuery.of(context).size.width/3,
                              //                           padding: EdgeInsets.only(bottom: 8),
                              //                           child: Text(
                              //                             'id2 : ${lid[index]["id2"]}',
                              //                             style: TextStyle(
                              //                               fontWeight: FontWeight.bold,
                              //                             ),
                              //                           ),
                              //                         ),
                              //                       ],
                              //                     ),
                              //
                              //
                              //                   ],
                              //                 )
                              //
                              //             ),
                              //           ),
                              //         ),
                              //       );
                              //     }
                              //
                              // ),

                            ],
                          ),
                        ),

                      ],
                    ),
                  ),
                ),
              ],
            ),
            drawer: Drawer(
              child: drawerItems,
            ),
            bottomNavigationBar: CurvedNavigationBar(
              backgroundColor: Colors.green,
              color: Colors.white,
              onTap: (index) {
                if (index == 0) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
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
}
