import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:google_fonts/google_fonts.dart';
class Guidance_widget_display extends StatefulWidget {
  @override
  State<Guidance_widget_display> createState() => _Guidance_widget_displayState();
}

class _Guidance_widget_displayState extends State<Guidance_widget_display> {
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
    // Center(child: Text('محتوى الارشاد')),
    return
      Column(
        children: [

          Expanded(
            child: ListView.builder(
                itemCount: count,
                itemBuilder: (context, index) {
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
                        padding: EdgeInsets.all(8),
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
                                          bottom: 8),
                                      child: Text(
                                        'موضوع المقال : ${ldata[index]["e6"]}',
                                        style: TextStyle(
                                          fontWeight:
                                          FontWeight
                                              .bold,
                                        ),
                                      ),
                                    ),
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
                                        '  ${ldata[index]["e19"]}',
                                        style: TextStyle(
                                          fontWeight:
                                          FontWeight
                                              .bold,
                                        ),
                                      ),
                                    ),
                                    //SizedBox(width: 60),

                                  ],
                                ),
                                Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment
                                      .spaceBetween,
                                  children: [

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
                                        'الكاتب : ${ldata[index]["e6"]}',
                                        style: TextStyle(
                                          fontWeight:
                                          FontWeight
                                              .bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Container(
                                      width: MediaQuery.of(
                                          context)
                                          .size
                                          .width /
                                          2,

                                    ),
                                    ElevatedButton(
                                      onPressed: () {
                                        // Navigator.push(
                                        //   context,
                                        //   MaterialPageRoute(builder: (context) => postdetal()),
                                        // );
                                      },
                                      style: ElevatedButton.styleFrom(
                                        primary: Colors.green,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(2),
                                        ),
                                      ),
                                      child: Text(
                                        'المزيد',
                                        style: TextStyle(
                                          color: Colors.white,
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