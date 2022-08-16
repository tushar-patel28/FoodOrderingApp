import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:siyaa/preferences.dart';

import 'DarkThemeStyle.dart';
import 'login.dart';

class profile1 extends StatefulWidget {
  const profile1({Key? key}) : super(key: key);

  @override
  State<profile1> createState() => _profile1State();
}

class _profile1State extends State<profile1> {
  File? file;

  @override
  Widget build(BuildContext context) {
    final themeChange = Provider.of<DarkThemeProvider>(context);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          children: [
            SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () => pickImage(),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(50),
                    child: Container(
                      height: 100,
                      width: 100,
                      child: file == null
                          ? Image.asset(
                              'images/image4.png',
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                            )
                          : Image.file(
                              file!,
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Text(
              'Siya Patel',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            Text(
              'siyahpatel@gmail.com',
              style: TextStyle(fontSize: 15, color: Colors.grey),
            ),
            SizedBox(height: 20),
            FutureBuilder(
              future: getData(),
              builder: (_, snapshot) {
                if (snapshot.connectionState == ConnectionState.none &&
                    snapshot.hasData == null) {
                  return Container(
                    height: 30,
                    color: Colors.red,
                  );
                } else if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 50,
                        width: 50,
                        child: CircularProgressIndicator(),
                      ),
                    ],
                  );
                }
                return Container(
                  height: 30,
                  color: Colors.green,
                  child: Text(snapshot.data.toString()),
                );
              },
            ),
            GestureDetector(
              onTap: () {
                showModalBottomSheet(
                    context: context, builder: (context) => customDialog());
              },
              child: option('Image', Icons.verified_user),
            ),
            GestureDetector(
                onTap: () {
                  setState(() async {
                    themeChange.darkTheme =
                        !await getBoolPrefs(Preferences.darkThemePref);
                  });
                },
                child: option('Mode', Icons.nightlight_round)),
            GestureDetector(
                onTap: () {},
                child: option('Theme', Icons.question_mark_outlined)),
            option('Settings', Icons.settings),
            option('Support', Icons.man),
            GestureDetector(
              onTap: () {
                prefs?.clear();
                Navigator.pushReplacement(
                    context, MaterialPageRoute(builder: (context) => login1()));
              },
              child: option('Logout', Icons.logout),
            ),
          ],
        ),
      ),
    );
  }

  Future<String> getData() async {
    String temp = '5';

    await Future.delayed(Duration(seconds: 5), () {
      temp = '50';
    });

    return temp;
  }

  Widget customDialog() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          child: Icon(
            Icons.star,
            size: 72,
          ),
        ),
        Text(
          'Congratulations',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        SizedBox(height: 20),
        TextButton(
            onPressed: () {
              Navigator.pop(context, '');
            },
            child: Text('Close')),
      ],
    );
  }

  Future pickImage() async {
    try {
      final image = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (image == null) return;
      final imageTemp = File(image.path);
      setState(() => this.file = imageTemp);
    } on PlatformException catch (e) {
      print('Failed to pick image: $e');
    }
  }

  Widget option(String name, IconData iconData) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: ListTile(
        tileColor: Colors.white24,
        leading: Icon(iconData),
        trailing: Icon(Icons.chevron_right),
        title: Text(name),
      ),
    );
  }
}
