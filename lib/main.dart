import 'package:flutter/material.dart';
import 'package:agriy_yeapp3clicks/view/screen/login_screen.dart';
import 'package:agriy_yeapp3clicks/models/User_class.dart';
import 'package:agriy_yeapp3clicks/view/screen/splash_screen.dart';
// import 'package:untitled3/LoginPage.dart';
import 'package:agriy_yeapp3clicks/view/screen/Page1.dart';
import 'package:agriy_yeapp3clicks/view/screen/Page2.dart';
import 'package:provider/provider.dart';
import 'data/http_handler.dart';
import 'package:mysql1/mysql1.dart';
// import 'package:flutter_localizations/flutter_localizations.dart';
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  final _pageController = PageController();
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<UserType>(
      create: (_) => UserType(),
      child: MaterialApp(
        // localizationsDelegates: [
        //   GlobalMaterialLocalizations.delegate,
        //   GlobalWidgetsLocalizations.delegate,
        // ],
        // supportedLocales: [
        //
        //   Locale('ar', 'AE'), // اللغة العربية - اليمن
        // ],
        //
        // locale: Locale('ar', 'AE'), // اللغة العربية - اليمن
        title: 'تطبيق السجل الزراعي',
        theme: ThemeData(
          primarySwatch: Colors.lightGreen,


        ),
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        routes: {
          '/': (context) => SplashScreen(),
          '/login': (context) => LoginScreen(),
          '/page1': (context) => Page1(),
          // '/page2': (context) => Page2(),
        },
      ),
    );
    // return MaterialApp(
    //   debugShowCheckedModeBanner: false,
    //   theme: ThemeData(primarySwatch: Colors.lightBlue),
    //   home:  SplashScreen(),
    // );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key}) : super(key: key);

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  HTTPHandler httpHandler = HTTPHandler();
  late Future<List<Photo>> photoList;

  @override
  void initState() {
    super.initState();
    photoList= httpHandler.fetchData() as Future<List<Photo>>;
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const  Text("السجات الزراعية"),
        ),
        body:FutureBuilder(
          future: photoList,
          builder: (context, snapshot)
          {
            if(snapshot.hasData)
            {
              return ListView.separated(
                itemCount: snapshot.data!.length,
                separatorBuilder: (context, index){
                  return Divider();
                },
                itemBuilder: (context, index)
                {
                  if(index ==0)
                  {
                    return Column(
                      children: [
                        const SizedBox(height: 20,),
                        buildCard(snapshot.data![index]),
                      ],
                    );
                  }
                  else {
                    return buildCard(snapshot.data![index]);
                  }
                },
              );

            }
            else if(snapshot.hasError)
            {
              return const Center(child: Text('Something went wrong'),);
            }
            else{
              return const Center(child: CircularProgressIndicator(),);
            }
          },
        )
    );
  }

  Widget buildCard(Photo photo) {
    return Card(
      elevation: 7,
      margin: const EdgeInsets.only(left: 16, right: 16),
      child: Container(
        height: 100,
        padding: const EdgeInsets.all(8),
        alignment: Alignment.center,
        child: ListTile(
          title: Text(photo.u3 ?? ''),
          // leading: CircleAvatar(
          //   child: photo.u2 != null
          //       ? Image.network(
          //     photo.u6!,
          //     errorBuilder: (BuildContext context, Object exception, StackTrace? stackTrace) {
          //       return Icon(Icons.image);
          //     },
          //   )
          //       : Icon(Icons.image),
          // ),
        ),
      ),
    );
  }
}
