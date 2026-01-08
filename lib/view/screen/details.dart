import 'package:agriy_yeapp3clicks/models/entitiy.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:agriy_yeapp3clicks/env.sample.dart';
import 'package:agriy_yeapp3clicks/view/screen/EditFarmer.dart';

class Details extends StatefulWidget {
  final Entitiy entitiy;

  Details({required this.entitiy});

  @override
  _DetailsState createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  void deleteStudent(context) async {
    await http.post(
      "${Env.URL_PREFIX}/delete.php" as Uri,
      body: {
        'id': widget.entitiy.e1.toString(),
      },
    );
    // Navigator.pop(context);
    Navigator.of(context)
        .pushNamedAndRemoveUntil('/', (Route<dynamic> route) => false);
  }

  void confirmDelete(context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: Text('Are you sure you want to delete this?'),
          actions: <Widget>[
            TextButton(
              child: Icon(Icons.cancel),
              // color: Colors.red,
              // textColor: Colors.white,
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: Icon(Icons.check_circle),
              // color: Colors.blue,
              // textColor: Colors.white,
              onPressed: () => deleteStudent(context),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Details'),
        actions: <Widget>[
          IconButton(
            icon: Icon(Icons.delete),
            onPressed: () => confirmDelete(context),
          ),
        ],
      ),
      body: Container(
        height: 270.0,
        padding: const EdgeInsets.all(35),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              "Name : ${widget.entitiy.e2}",
              style: TextStyle(fontSize: 20),
            ),
            Padding(
              padding: EdgeInsets.all(10),
            ),
            Text(
              "تصنيف الحهة : ${widget.entitiy.e5}",
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
      // floatingActionButton: FloatingActionButton(
      //   child: Icon(Icons.edit),
      //   // onPressed: () => Navigator.of(context).push(
      //   //   MaterialPageRoute(
      //   //     builder: (BuildContext context) => EditFarmer(entitiy:  e1: '', e2: '', e5: '', e7: '',),
      //   //   ),
      //   // ),
      // ),
    );
  }
}
