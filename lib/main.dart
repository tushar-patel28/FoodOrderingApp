import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:siyaa/INTERNAL.dart';
import 'package:siyaa/Smitpatel.dart';

// 'package:siyaa/ChangeTheme.dart';
import 'package:siyaa/demoui.dart';
import 'package:siyaa/detail_page.dart';
import 'package:siyaa/finallogin.dart';
import 'package:siyaa/preferences.dart';
import 'package:siyaa/profile.dart';
import 'package:provider/provider.dart';

import 'package:siyaa/project1.dart';
import 'package:siyaa/project3.dart';
import 'package:siyaa/sign.dart';
import 'package:siyaa/siyaapp7.dart';
import 'package:siyaa/travel.dart';
import 'package:siyaa/welcomepage.dart';
import 'package:siyaa/zomato.dart';

import 'DarkThemeStyle.dart';
import 'login.dart';
import 'demouii.dart';

//import 'ChangeTheme.darthange';
import 'RANDOM.dart';
import 'my_provider.dart';
import 'siyaapp1.dart';
import 'siyaapp2.dart';
import 'siyaapp3.dart';
import 'siyaapp4.dart';
import 'siyapage5.dart';
import 'siyaapp6.dart';
import 'wd1.dart';
import 'zomato.dart';
import 'demo1.dart';
import 'fwelcome.dart';
import 'WelcomePage.dart';
import 'Signup.dart';
import 'homepagef.dart';

import 'finallogin.dart';
import 'signupf.dart';
import 'CartPage.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  DarkThemeProvider themeChangeProvider = new DarkThemeProvider();

  @override
  void initState() {
    super.initState();
    getCurrentAppTheme();
  }

  void getCurrentAppTheme() async {
    themeChangeProvider.darkTheme =
        await getBoolPrefs(Preferences.darkThemePref);
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        return themeChangeProvider;
      },
      child: Consumer<DarkThemeProvider>(
        builder: (context, value, child) {
          return MultiProvider(
            providers: [
              ChangeNotifierProvider(create: (_) => Myprovider()),
            ],
            child: MaterialApp(
              title: 'Siya\'s Page',
              theme: Styles.themeData(
                  scaffoldBackgroundColor: Color(0xff2b2b2b),
                  themeChangeProvider.darkTheme, context),
              debugShowCheckedModeBanner: false,
              home: homepagef(
              ),
            ),
          );
        },
      ),
    );
  }
}

class Redirect extends StatefulWidget {
  const Redirect({Key? key}) : super(key: key);

  @override
  State<Redirect> createState() => _RedirectState();
}

class _RedirectState extends State<Redirect> {
  @override
  void initState() {
    super.initState();
    getStatus();
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }

  getStatus() async {
    bool login = false;
    login = await getBoolPrefs(Preferences.loginPref);

    if (login) {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => profile1()));
    } else {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => login1()));
    }
  }
}

var Obj = {
  "key": "value",
};

class Demo extends StatefulWidget {
  const Demo({Key? key}) : super(key: key);

  @override
  State<Demo> createState() => _DemoState();
}

class _DemoState extends State<Demo> {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key, required this.title}) : super(key: key);

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter += 2;
    });
  }

  Widget stars = Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(Icons.star, color: Colors.green[500]),
      Icon(Icons.star, color: Colors.green[500]),
      Icon(Icons.star, color: Colors.green[500]),
      const Icon(Icons.star, color: Colors.black),
      const Icon(Icons.star, color: Colors.black),
    ],
  );

  final iconList = DefaultTextStyle.merge(
    style: TextStyle(
      color: Colors.black,
      fontWeight: FontWeight.w800,
      fontFamily: 'Roboto',
      letterSpacing: 0.5,
      fontSize: 18,
      height: 2,
    ),
    child: Container(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            children: [
              Icon(Icons.kitchen, color: Colors.green[500]),
              const Text('PREP:'),
              const Text('25 min'),
            ],
          ),
          Column(
            children: [
              Icon(Icons.timer, color: Colors.green[500]),
              const Text('COOK:'),
              const Text('1 hr'),
            ],
          ),
          Column(
            children: [
              Icon(Icons.restaurant, color: Colors.green[500]),
              const Text('FEEDS:'),
              const Text('4-6'),
            ],
          ),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Strawberry waffle',
              style: TextStyle(fontSize: 30),
            ),
            const Text(
              ' Belgian waffles are beloved for their extra-deep pockets—the better for filling with butter, jam, or maple syrup. They are often thicker than their American counterparts, and made with a yeasted batter and crunchy pearl sugar. There\'s nothing quite like a classic Belgian waffle.',
            ),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.red, width: 1),
              ),
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.all(10),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      stars,
                      const Text(
                        '150 Reviews',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w800,
                          fontFamily: 'Roboto',
                          letterSpacing: 0.5,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                  iconList,
                ],
              ),
            ),
            Image.asset(
              "images/image1.png",
              height: 300,
              width: 400,
              fit: BoxFit.fitWidth,
            )
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        backgroundColor: Colors.greenAccent,
        elevation: 14,
        child: const Icon(Icons.add, color: Colors.pink),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
