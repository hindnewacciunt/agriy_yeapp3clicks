
import 'package:mysql1/mysql1.dart';
import 'package:convert/convert.dart';
import 'package:http/http.dart'as http;
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'Page1.dart';
import 'Page2.dart';
//
// void main() async {
//   final settings = ConnectionSettings(
//     host: 'localhost',
//     port: 3306,
//     user: 'root',
//     password: '',
//     db: 'flutter',
//   );
//
//   final conn = await MySqlConnection.connect(settings);
//
//   // استعلام SQL لاسترداد بيانات المستخدم
//   final results = await conn.query('SELECT u7, u6, u1, u2, u3 FROM users');
//
//   // استعادة البيانات المستردة
//   for (var row in results) {
//     print('u7: ${row['u7']}');
//     print('u6: ${row['u6']}');
//     print('u1: ${row['u1']}');
//     print('u2: ${row['u2']}');
//     print('u3: ${row['u3']}');
//     print('----------------------');
//   }
//
//   await conn.close();
// }
//
// class MyApp extends StatelessWidget {
//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: SplashScreen(),
//     );
//   }
// }
class LoginScreen extends StatefulWidget {
  @override

  State<StatefulWidget> createState() => StartState();
}

class StartState extends State<LoginScreen> {
  bool _passwordVisible = false; // تعيين الحالة الابتدائية لعرض كلمة المرور
  TextEditingController username = TextEditingController(text: "");
  TextEditingController password = TextEditingController(text: "");
  //encrypt password to md5 due password entity in table user is md5 for more secure


  Future<bool> login_api()async{

    var url = Uri.parse("https://api.yemaneat.com/login.php");
    var headers = {
      'Accept': '*/*'
    };
    var request = http.MultipartRequest('POST', url);
    request.fields.addAll({
      'user': username.text,
      'pass': password.text,
    });
    request.headers.addAll(headers);
    var res = await request.send();
    var response = await http.Response.fromStream(res);
    if(res.statusCode==200){
      if(response.body.contains("u6")){

        if(username.text=="admin"&&response.body.toString().contains("Super")){
          Provider.of<UserType>(context, listen: false).setUserType(1);
        }
        else{
          Provider.of<UserType>(context, listen: false).setUserType(2);
        }
        return true;

      }
      else{
        return false;
      }

    }
    else{
      return false;
      print("error");
    }
  }



  @override
  Widget build(BuildContext context) {
    return initWidget();
  }

  initWidget() {

    // تعيين الحالة الابتدائية لعرض كلمة المرور

    return Scaffold(

        body: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  height: 300,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(90),bottomRight: Radius.circular (90)),
                    color: new Color(0xff1d5717),
                    gradient: LinearGradient(colors: [(new  Color(0xff71da46)), new Color(0xff1d5717)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            margin: EdgeInsets.only(top: 50),
                            child: Image.asset(
                              "assets/images/logoagry.png",
                              height: 90,
                              width: 90,
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(right: 20, top: 20),
                            alignment: Alignment.bottomRight,
                            child: Center(
                              child: Text(
                                "تسجيل الدخول",
                                style: TextStyle(
                                    fontSize: 20,
                                    color: Colors.white
                                ),
                              ),
                            ),
                          )
                        ],
                      )
                  ),
                ),

                Container(
                  alignment: Alignment.center,
                  margin: EdgeInsets.only(left: 20, right: 20, top: 70),
                  padding: EdgeInsets.only(left: 20, right: 20),
                  height: 54,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    color: Colors.grey[200],
                    boxShadow: [
                      BoxShadow(
                          offset: Offset(0, 10),
                          blurRadius: 50,
                          color: Color(0xffEEEEEE)
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: username,
                    onSubmitted: (val){
                      username.text=val;
                    },
                    textAlign: TextAlign.right,
                    cursorColor: Color(0xff1d5717),
                    decoration: InputDecoration(
                      icon: Icon(
                        Icons.email,
                        color: Color(0xff1d5717),
                      ),
                      hintText: "ادخل اسم المستخدم هنا",
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                    ),
                  ),
                ),

                Container(
                  alignment: Alignment.center,
                  margin: EdgeInsets.only(left: 20, right: 20, top: 20),
                  padding: EdgeInsets.only(left: 20, right: 20),
                  height: 54,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    color: Color(0xffEEEEEE),
                    boxShadow: [
                      BoxShadow(
                          offset: Offset(0, 20),
                          blurRadius: 100,
                          color: Color(0xffEEEEEE)
                      ),
                    ],
                  ),

                  child: TextField(
                    controller: password,
                    onSubmitted: (val){
                      password.text=val;

                    },
                    textAlign: TextAlign.right,
                    cursorColor: Color(0xff1d5717),
                    obscureText: !_passwordVisible, // استخدام الحالة لتحديد ما إذا كانت كلمة المرور مخفية أو ظاهرة
                    decoration: InputDecoration(
                      focusColor: Color(0xff1d5717),
                      icon: IconButton(
                        icon: Icon(
                          _passwordVisible ? Icons.visibility : Icons.visibility_off,
                          color: Color(0xff1d5717),
                        ),
                        onPressed: () {
                          setState(() {
                            _passwordVisible = !_passwordVisible; // تبديل الحالة عند النقر على الأيقونة
                          });
                        },
                      ),
                      hintText: "كلمة المرور",
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                    ),
                  ),
                ),
                //
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.center,
                //   children: [
                //     Row(
                //       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                //       children: [
                //         Text('منسق مديرية '),
                //         Radio(
                //           value: 1,
                //           groupValue: Provider.of<UserType>(context),
                //           onChanged: (value) {
                //             Provider.of<UserType>(context, listen: false).setUserType(1);
                //           },
                //           activeColor: Colors.green, // تعيين لون الـ Radio المحدد
                //         ),
                //       ],
                //     ),
                //     Row(
                //       mainAxisAlignment: MainAxisAlignment.start,
                //       children: [
                //         Text('منسق منطقة '),
                //         Radio(
                //           value: 2,
                //           groupValue: Provider.of<UserType>(context),
                //           onChanged: (value) {
                //             Provider.of<UserType>(context, listen: false).setUserType(2);
                //           },
                //
                //           activeColor: Colors.green, // تعيين لون الـ Radio المحدد
                //         ),
                //       ],
                //     ),
                //   ],
                // ),
                // SizedBox(height: 11),
                // ElevatedButton(
                //   onPressed: () {
                //     int userType = Provider.of<UserType>(context, listen: false).getUserType();
                //     if (userType == 1) {
                //       Navigator.pushNamed(context, '/page1');
                //     } else if (userType == 2) {
                //       Navigator.pushNamed(context, '/page2');
                //     }
                //   },
                //   child: Text('تسجيل الدخول'),
                // ),

                SizedBox(height: 11),
                SizedBox(height: 11),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: ElevatedButton(
                    onPressed: () async {

                      bool c = await login_api();

                      if( c){
                        int userType = Provider.of<UserType>(context, listen: false).getUserType();
                        if (userType == 1) {
                          Navigator.pushNamed(context, '/page1');
                        } else if (userType == 2) {
                          // Navigator.pushNamed(context, '/page2');
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>Page2()));
                        }
                        // Write Click Listener Code Here.
                      }
                      else{
                        SnackBar s = SnackBar(content: Text("! خطأ في كلمة المرور أو الباسوورد")
                          ,backgroundColor: Colors.red,);
                        ScaffoldMessenger.of(context).showSnackBar(s);



                      }


                    },
                    style: ElevatedButton.styleFrom(
                      primary: new Color(0xff1d5717),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                      minimumSize: Size(double.infinity, 60),
                      textStyle: TextStyle(color: Colors.white,fontSize: 20),
                    ),
                    child: Text('تسجيل الدخول',style: TextStyle(color: Colors.white),),
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("اذا لا تمتلك حساب تواصل مع المسؤل  "),
                      // GestureDetector(
                      //   child: Text(
                      //     "مسؤل النظام",
                      //     style: TextStyle(
                      //         color: Color(0xff1d5717)
                      //     ),
                      //   ),
                      //   onTap: () {
                      //     // Write Tap Code Here.
                      //     // Navigator.push(
                      //     //     context,
                      //     //     MaterialPageRoute(
                      //     //       builder: (context) => (),
                      //     //     )
                      //     // );
                      //   },
                      // )
                    ],
                  ),
                )
              ],
            )
        )
    );
  }
}

class UserType extends ChangeNotifier {
  late int _userType;

  int getUserType() => _userType;

  void setUserType(int userType) {
    _userType = userType;
    notifyListeners();
  }
}