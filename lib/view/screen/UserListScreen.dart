import 'package:flutter/material.dart';
import 'package:mysql1/mysql1.dart';
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'User Data',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: UserListScreen(),
    );
  }
}

class UserListScreen extends StatefulWidget {
  @override
  _UserListScreenState createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  List<Map<String, dynamic>> users = [];

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    final settings = ConnectionSettings(
      host: 'https://api.yemaneat.com/',
      port: 3306,
      user: 'thresoox_albatul_u',
      password: 'three*clicksalbatul',
      db: 'thresoox_albatul_u',
    );

    final conn = await MySqlConnection.connect(settings);

    final results = await conn.query('SELECT u7, u6, u1, u2, u3 FROM users');

    setState(() {
      users = results.toList().cast<Map<String, dynamic>>();
    });

    await conn.close();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('User List'),
      ),
      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (BuildContext context, int index) {
          return ListTile(
            title: Text('u7: ${users[index]['u7']}'),
            subtitle: Text('u6: ${users[index]['u6']}'),
          );
        },
      ),
    );
  }
}