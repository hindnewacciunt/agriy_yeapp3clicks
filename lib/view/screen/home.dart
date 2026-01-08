import 'package:agriy_yeapp3clicks/models/entitiy.dart';
import 'package:agriy_yeapp3clicks/view/screen/Page2.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:agriy_yeapp3clicks/env.sample.dart';
import 'package:agriy_yeapp3clicks/models/entitiy.dart';
import './details.dart';
import './create.dart';

class Home extends StatefulWidget {
  Home({required Key key}) : super(key: key);
  @override
  HomeState createState() => HomeState();
}

class HomeState extends State<Home> {
  late Future<List<Entitiy>> entities;
  final studentListKey = GlobalKey<HomeState>();

  @override
  void initState() {
    super.initState();
    entities = getEntitiyList();
  }

  Future<List<Entitiy>> getEntitiyList() async {
    final response = await http.get("${Env.URL_PREFIX}/list.php" as Uri);
    final items = json.decode(response.body).cast<Map<String, dynamic>>();
    List<Entitiy> entities = items.map<Entitiy>((json) {
      return Entitiy.fromJson(json);
    }).toList();

    return entities;
  }

  @override
  Widget build(BuildContext context) {
    var entitiyListKey;
    return Scaffold(
      key: entitiyListKey,
      appBar: AppBar(
        title: Text('Entitiy List'),
      ),
      body: Center(
        child: FutureBuilder<List<Entitiy>>(
          future: entities,
          builder: (BuildContext context, AsyncSnapshot snapshot) {
            // By default, show a loading spinner.
            if (!snapshot.hasData) return CircularProgressIndicator();
            // Render student lists
            return ListView.builder(
              itemCount: snapshot.data.length,
              itemBuilder: (BuildContext context, int index) {
                var data = snapshot.data[index];
                return Card(
                  child: ListTile(
                    leading: Icon(Icons.person),
                    trailing: Icon(Icons.view_list),
                    title: Text(
                      data.name,
                      style: TextStyle(fontSize: 20),
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Page2()),
                      );
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
      // floatingActionButton: FloatingActionButton(
      //   child: Icon(Icons.add),
      //   onPressed: () {
      //     Navigator.push(context, MaterialPageRoute(builder: (_) {
      //       return Create(refreshStudentList: ,);
      //     }));
      //   },
      // ),
    );
  }
}