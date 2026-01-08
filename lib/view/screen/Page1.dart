import 'package:agriy_yeapp3clicks/view/screen/Page2.dart';
import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import '../widget/drawer.dart';
import 'package:google_fonts/google_fonts.dart';
class Page1 extends StatelessWidget {
  // const Page1({Key key}) : super(key: key);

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

    // Define the items that will be displayed in the drawer. In this case, we have two items.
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
      ],
    );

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
            SizedBox(height: 10),
        Container(
          width: double.infinity,
          margin: EdgeInsets.symmetric(horizontal: 10),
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
          child: Column(
            children: [
              ListView(
                shrinkWrap: true,
                padding: EdgeInsets.all(10),
                children: [
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'اسم المزرعة  ',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'الموسم الزراعي',
                            style: TextStyle(
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'المنطقة - المحافظة - المديرية',
                            style: TextStyle(
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'منسق المديرية',
                            style: TextStyle(
                              color: Colors.black,
                            ),
                          ),


                        ],
                      ),
                      SizedBox(height: 5),
                      Spacer(),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            '200 هكتارالمساحة ',
                            style: TextStyle(
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                      // Spacer(),
                      // Column(
                      //   crossAxisAlignment: CrossAxisAlignment.center,
                      //   children: [
                      //     Text(
                      //       'قيد المراجعة ',
                      //       style: TextStyle(
                      //         color: Colors.blue[900],
                      //       ),
                      //     ),
                      //
                      //   ],
                      // ),

                    ],
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width / 3,
                    padding: EdgeInsets.only(bottom: 8),
                    child: SingleChildScrollView(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          SizedBox(width: 5),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(right: 10), // إضافة هامش على اليمين بمقدار 10 بكسل
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  // ElevatedButton(
                                  //   onPressed: () {
                                  //     Navigator.push(
                                  //       context,
                                  //       MaterialPageRoute(builder: (context) => FindTicketPage()),
                                  //     );
                                  //   },
                                  //   style: ElevatedButton.styleFrom(
                                  //     primary: Colors.green,
                                  //     shape: RoundedRectangleBorder(
                                  //       borderRadius: BorderRadius.circular(10),
                                  //     ),
                                  //     minimumSize: Size(90, 30),
                                  //   ),
                                  //   child: Text(
                                  //     'تفاصيل',
                                  //     style: TextStyle(
                                  //       color: Colors.white,
                                  //     ),
                                  //   ),
                                  // ),
                                  SizedBox(width: 5),
                                  ElevatedButton(
                                    onPressed: () {
                                      // Add the required action here
                                    },
                                    style: ElevatedButton.styleFrom(
                                      primary: Colors.blue[800],
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    child: Text(
                                      'اعتماد',
                                      style: TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  ElevatedButton(
                                    onPressed: () {
                                      // Add the required action here
                                    },
                                    style: ElevatedButton.styleFrom(
                                      primary: Colors.red,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    child: Text(
                                      'رفض',
                                      style: TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    'قيد المراجعة',
                                    style: TextStyle(
                                      color: Colors.blue[900],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 50),
              Divider(
                thickness: 1,
              ),

               ListView(
                shrinkWrap: true,
                padding: EdgeInsets.all(10),
                children: [
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'اسم المزرعة  ',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'الموسم الزراعي',
                            style: TextStyle(
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'المنطقة - المحافظة - المديرية',
                            style: TextStyle(
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'منسق المديرية',
                            style: TextStyle(
                              color: Colors.black,
                            ),
                          ),


                        ],
                      ),
                      SizedBox(height: 5),
                      Spacer(),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            '200 هكتارالمساحة ',
                            style: TextStyle(
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                      // Spacer(),
                      // Column(
                      //   crossAxisAlignment: CrossAxisAlignment.center,
                      //   children: [
                      //     Text(
                      //       'قيد المراجعة ',
                      //       style: TextStyle(
                      //         color: Colors.blue[900],
                      //       ),
                      //     ),
                      //
                      //   ],
                      // ),

                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(

                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              // ElevatedButton(
                              //   onPressed: () {
                              //     Navigator.push(
                              //       context,
                              //       MaterialPageRoute(builder: (context) => FindTicketPage()),
                              //     );
                              //   },
                              //   style: ElevatedButton.styleFrom(
                              //     primary: Colors.green,
                              //     shape: RoundedRectangleBorder(
                              //       borderRadius: BorderRadius.circular(10),
                              //     ),
                              //   ),
                              //   child: Text(
                              //     'تفاصيل',
                              //     style: TextStyle(
                              //       color: Colors.white,
                              //     ),
                              //   ),
                              // ),
                              SizedBox(width: 10), // مسافة بين الزر الأول والزر الثاني
                              ElevatedButton(
                                onPressed: () {
                                  // Add the required action here
                                },
                                style: ElevatedButton.styleFrom(
                                  primary: Colors.blue,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: Text(
                                  'اعتماد',
                                  style: TextStyle(
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              SizedBox(width: 10), // مسافة بين الزر الثاني والزر الثالث
                              ElevatedButton(
                                onPressed: () {
                                  // Add the required action here
                                },
                                style: ElevatedButton.styleFrom(
                                  primary: Colors.red,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: Text(
                                  'رفض',
                                  style: TextStyle(
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              Text(
                                'قيد المراجعة ',
                                style: TextStyle(
                                  color: Colors.blue[900],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ]),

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
                MaterialPageRoute(builder: (context) => Page2()),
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
      ),
    );
  }
}