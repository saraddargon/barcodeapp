// ignore_for_file: prefer_final_fields, unnecessary_string_interpolations, prefer_const_constructors, prefer_interpolation_to_compose_strings, use_build_context_synchronously, prefer_const_constructors_in_immutables, no_leading_underscores_for_local_identifiers

import 'package:barcodeapp/content/button/button1.dart';
import 'package:barcodeapp/content/button/button3.dart';
import 'package:barcodeapp/content/button/button4.dart';
import 'package:barcodeapp/content/homepage.dart';
import 'package:barcodeapp/global.dart';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:get_storage/get_storage.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:barcodeapp/scanner.dart';
import 'button/button2.dart';

class MainPage2 extends StatefulWidget {
  MainPage2({Key? key}) : super(key: key);

  @override
  SMainPageState createState() => SMainPageState();
}

class SMainPageState extends State<MainPage2> {
  //final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  DBData dbs = DBData();
  GetStorage box = GetStorage();
  final TextEditingController _checkNo = TextEditingController();
  final TextEditingController _user = TextEditingController();
  int _selectedIndex = 0;
  //int preLoad = 0;
  double preLoad = 0;
  double optc = 0;
  String preLoadText = "0%";
  String userIds = "";
  final snackBarDownload = SnackBar(
    content: Text(
      'Check data successfully.',
      style: TextStyle(color: Colors.black),
    ),
    duration: Duration(seconds: 1),
    backgroundColor: Colors.orange.shade200,
  );
  final snackBarUpload = SnackBar(
    content: Text('Data successfully.', style: TextStyle(color: Colors.black)),
    duration: Duration(seconds: 1),
    backgroundColor: Colors.orange.shade200,
  );

  @override
  initState() {
    super.initState();
    dbs.loadData = false;
    dbs.checkNo = box.read("UserID");
    userIds = box.read("UserID");
    _user.text = dbs.users;
    _checkNo.text = dbs.checkNo;
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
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
                      Color.fromARGB(255, 81, 190, 253),
                      Color.fromARGB(255, 81, 190, 253),
                      Color.fromARGB(255, 81, 190, 253),
                      Color.fromARGB(255, 110, 200, 252),
                    ],
                  ),
                ),
                child: SingleChildScrollView(
                  physics: AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 35, vertical: 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: <Widget>[
                      SizedBox(height: 10),
                      Text(
                        'Select Menu.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'User ID : ' + dbs.users,
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                      SizedBox(height: 50),
                      //Input Textfile //
                      //buildCheckNo(context),
                      Button1(),
                      SizedBox(height: 4),
                      Button2(),
                      SizedBox(height: 4),
                      Button3(),
                      SizedBox(height: 4),
                      Button4(),
                    ],
                  ),
                ),
              ),

              ///Navigatoin//
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.blueGrey,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Back'),
          BottomNavigationBarItem(
            icon: Icon(null),
            label: '',
            backgroundColor: Colors.orangeAccent,
          ),
          BottomNavigationBarItem(icon: Icon(null), label: ''),
        ],
        selectedLabelStyle: TextStyle(fontSize: 16),
        unselectedLabelStyle: TextStyle(fontSize: 12),
        unselectedItemColor: Colors.white,
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.orange[200],
        onTap: _onItemTapped,
      ),
    );
  }

  ///////////function///////
  Future<void> _onItemTapped(int index) async {
    setState(() {
      _selectedIndex = index;
    });
    if (index == 1) {
      //getScanQR();
    } else if (index == 2) {
      //  _showMyDialogClear(dbs.checkNo);
      //Call Function Clear//
    } else if (index == 0) {
      _showMyDialogUpload(dbs.checkNo);
    }
  }

  Future<String> getScanQR() async {
    // String _value = await FlutterBarcodeScanner.scanBarcode(
    //   "#ff6666",
    //   "Cancel",
    //   true,
    //   ScanMode.QR,
    // );
    String _value = await getScanQRA(context);
    if (_value == '-1') _value = "";
    setState(() {
      _checkNo.text = _value;
    });
    // await getCheckNo(context, _value);
    return _value;
  }

  _showMaterialDialog(BuildContext context, String _value1) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Check No. Invalid!"),
        content: Text("Please.. $_value1 on Server!"),
        actions: <Widget>[
          // ignore: deprecated_member_use
          ElevatedButton(
            child: Text('Close'),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }

  _showMaterialDialog2(BuildContext context, String _value1) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("User Empty!", style: TextStyle(color: Colors.red)),
        content: Text(
          "Please..Insert User.",
          style: TextStyle(color: Colors.red),
        ),
        actions: <Widget>[
          // ignore: deprecated_member_use
          ElevatedButton(
            child: Text('Close'),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }

  Future<void> getCheckNo(BuildContext context, String _value1) async {
    var url = dbs.url + '' + _value1;

    try {
      if (_checkNo.text != '' && _user.text != '') {
        if (dbs.loadData) {
          var resp = await http.get(Uri.parse(url));
          if (resp.statusCode == 200) {
            List<dynamic> data = jsonDecode(resp.body);
            //  List<CheckNoList> data2 =
            //     data.map((data) => CheckNoList.fromJson(data)).toList();

            print(data[0]['CheckNo']);
            dbs.checkNo = await data[0]['CheckNo'];
            if (dbs.users != '') {
              //Insert to DB Sqlite//

              await _showMyDialogDownload(_checkNo.text);
              //Insert DB Row Sqlite//
            } else {
              _showMaterialDialog2(context, _user.text);
            }
          }
        } else {
          dbs.checkNo = _checkNo.text;
          dbs.users = _user.text;

          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => FxApp02()),
          );
        }
      }
    } catch (error) {
      dbs.checkNo = "Error";
      _showMaterialDialog(context, _value1);
      //throw Exception("Exception occured: $error");
    }
  }

  //Widget//

  ///////Message Box///
  // ignore: unused_element
  Future<void> _showMyDialogClear(String _ckNo) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Do you want to delete items. \n' + _ckNo,
            style: TextStyle(color: Colors.red),
          ),
          content: SingleChildScrollView(
            child: Column(
              children: const <Widget>[
                Text(
                  'ต้องการลบข้อมูลทั้งหมดหรือไม่?',
                  style: TextStyle(color: Colors.red),
                ),

                ///Text('Would you like to approve of this message?'),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text('Confirm'),
              onPressed: () async {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  //Download//
  Future<void> _showMyDialogDownload(String _ckNo) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Do you want to download Fixed Asset. \n' + _ckNo,
            style: TextStyle(color: Colors.blue),
          ),
          content: SingleChildScrollView(
            child: Column(
              children: const <Widget>[
                Text(
                  'ต้องการ Download ข้อมูลลงเครื่องหรือไม่?',
                  style: TextStyle(color: Colors.green),
                ),

                ///Text('Would you like to approve of this message?'),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text('Confirm'),
              onPressed: () async {
                Navigator.of(context).pop();

                /*
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FxApp02(),
                    ));
                    */
              },
            ),
            TextButton(
              child: Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
  //Upload//

  //Download//
  Future<void> _showMyDialogUpload(String _ckNo) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Back to Main Page?',
            style: TextStyle(color: Colors.black),
          ),
          content: SingleChildScrollView(
            child: Column(
              children: const <Widget>[
                Text(
                  'ต้องการกลับไปหน้าแรก หรือไม่?',
                  style: TextStyle(color: Colors.pink),
                ),

                ///Text('Would you like to approve of this message?'),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text('Confirm'),
              onPressed: () async {
                // Navigator.of(context).pop();
                // await upDateRowSqInsert();
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => FxApp02()),
                );
              },
            ),
            TextButton(
              child: Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
