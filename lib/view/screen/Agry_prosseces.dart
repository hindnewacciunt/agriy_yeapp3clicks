import 'package:agriy_yeapp3clicks/view/widget/agryi_prosseces/Cropper_widget.dart';
import 'package:agriy_yeapp3clicks/view/widget/agryi_prosseces/Dunging_widget.dart';
import 'package:agriy_yeapp3clicks/view/widget/agryi_prosseces/Irrigation_widget.dart';
import 'package:agriy_yeapp3clicks/view/widget/agryi_prosseces/Setup_land_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widget/agryi_prosseces/Seeding_widget.dart';
import 'Record_pag.dart';
class Agry_prosseces extends StatefulWidget {
  @override
  _Record_detailsState createState() => _Record_detailsState();
}
class _Record_detailsState extends State<Agry_prosseces> {
  late String dropdownValue1;
  late String dropdownValue2;
  final List<String> _tabs = [
    'التجهيز',
    'البذار',
    'الري',
    'التسميد',
    'عمليات اخرى',

  ];
  @override
  Widget build(BuildContext context) {
    return Directionality(
        textDirection: TextDirection.rtl,
        child:Scaffold(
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
      ),)
    );
  }
}