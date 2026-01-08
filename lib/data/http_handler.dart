import 'dart:convert';
import 'package:agriy_yeapp3clicks/data/http_handler.dart';
import 'package:agriy_yeapp3clicks/models/User_class.dart';
import 'package:http/http.dart'  as http;


class HTTPHandler{
  String url = "https://yemaneat.com/";
  Future<List<Photo>> fetchData() async{
    List<Photo> myList =[];
    final respond = await http.get(Uri.parse(url));
    if(respond.statusCode==200)
    {
      // If the server did return a 200 OK response,
      // then parse the JSON.
      var data = jsonDecode(respond.body);
      for(Map<String, dynamic> d in data)
      {
        Photo photo= Photo.fromJSON(d);
        myList.add(photo);
      }
      return myList;
    }
    else{
      // If the server did not return a 200 OK response,
      // then throw an exception.
      throw Exception('${respond.statusCode}');
    }
  }
}

