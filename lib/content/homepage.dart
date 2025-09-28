// ignore_for_file: prefer_final_fields, unnecessary_string_interpolations, prefer_const_constructors, annotate_overrides, library_private_types_in_public_api, prefer_const_constructors_in_immutables

import 'package:barcodeapp/content/userid.dart';
import 'package:barcodeapp/global.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'buildload.dart';

class FxApp02 extends StatefulWidget {
  FxApp02({Key? key}) : super(key: key);
  @override
  _FxApp02State createState() => _FxApp02State();
}

class _FxApp02State extends State<FxApp02> {
  DBData dbs = DBData();
  @override
  initState() {
    super.initState();
    setdefault();
  }

  void setdefault() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString("dDate", DateTime.now().toString().substring(0, 10));
    prefs.setString("pWO", "");
    prefs.setString("pWOTAG", "");
    prefs.setString("pwoCheck", "");
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: GestureDetector(
          child: Stack(
            children: <Widget>[
              Container(
                height: double.infinity,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    colors: const [
                      Color.fromARGB(255, 49, 180, 255),
                      Color.fromARGB(255, 49, 180, 255),
                      Color.fromARGB(255, 49, 180, 255),
                      Color.fromARGB(255, 110, 200, 252),
                    ],
                  ),
                ),
                child: SingleChildScrollView(
                  physics: AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.symmetric(
                    horizontal: 35,
                    vertical: 15,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: <Widget>[
                      SizedBox(height: 40),
                      Text(
                        '${dbs.versoin}',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      BuildButtonLoad(),
                      SizedBox(height: 5),
                      SizedBox(height: 5),
                      SizedBox(height: 20),
                      UserID(),
                      SizedBox(
                        height: 30,
                        child: Text(
                          'Status : Ready.',
                          style: TextStyle(
                            color: Color.fromARGB(255, 45, 46, 48),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
