// ignore_for_file: prefer_interpolation_to_compose_strings, prefer_const_constructors

import 'dart:async';
import 'dart:convert';
import 'package:barcodeapp/content/checkstock/checkstock2.dart';
import 'package:http/http.dart' as http;
import 'package:barcodeapp/global.dart';
import 'package:barcodeapp/model/sqlmanament.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ignore: must_be_immutable
class CheckStock1 extends StatefulWidget {
  String tobj = "";
  //Packing({Key? key, required this.tobj}) : super(key: key);
  CheckStock1({Key? key}) : super(key: key);

  @override
  CheckStock1State createState() => CheckStock1State();
}

class CheckStock1State extends State<CheckStock1> {
  final ButtonStyle style = ElevatedButton.styleFrom(
    textStyle: const TextStyle(fontSize: 20),
    elevation: 5.0,
    //foregroundColor: Colors.white,
    backgroundColor: Colors.white,
    padding: EdgeInsets.all(20),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
    ),
  );
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  Sqlmanagement sqm = Sqlmanagement();
  DBData dbs = DBData();

  bool statusErr = false;
  String barcode = "";
  String location = "";
  String checkby = "";
  int CountA = 0;

  late FocusNode myFocusNode;
  late FocusNode myFocusNode2;
  final ButtonStyle flatButtonStyle1 = TextButton.styleFrom(
    foregroundColor: Colors.black87,
    //minimumSize: Size(88, 36), //Size(88, 36),
    padding: EdgeInsets.symmetric(horizontal: 16.0),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(2.0)),
    ),
  );

  final snackBar = const SnackBar(
    content: Text(
      'save data successfully.',
      style: TextStyle(color: Colors.black),
    ),
    duration: Duration(seconds: 1),
    backgroundColor: Color(0xffE5FFCC),
  );
  final snackBarBack = const SnackBar(
    content: Text(
      'clear data successfully.',
      style: TextStyle(color: Colors.black),
    ),
    duration: Duration(seconds: 1),
    backgroundColor: Colors.orange,
  );
  String remark = "";
  final formatter = NumberFormat("###,###");
  int iQty = 0;
  int qtyNew = 0;
  String sStatus = "";
  int _selectedIndex = 0;
  bool _CheckBL = false;

  static const TextStyle optionStyle =
      TextStyle(fontSize: 30, fontWeight: FontWeight.bold);
  // ignore: unused_field
  static const List<Widget> _widgetOptions = <Widget>[
    Text(
      'Index 0: Save Data',
      style: optionStyle,
    ),
    Text(
      'Index 1: Scan New',
      style: optionStyle,
    ),
    Text(
      'Index 2: Clear',
      style: optionStyle,
    ),
  ];

  @override
  initState() {
    //SystemChannels.textInput.invokeMethod('TextInput.hide');
    super.initState();
    myFocusNode = FocusNode();
    myFocusNode2 = FocusNode();
    if (dbs.users != "") {}
    //FocusManager.instance.primaryFocus.unfocus();
    //FocusScope.of(context).unfocus();
    setDefault();
  }

  void setDefault() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('CheckNo', "");
    prefs.setString('Location', "");
  }

  @override
  void dispose() {
    // Clean up the focus node when the Form is disposed.
    myFocusNode.dispose();
    myFocusNode2.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: Text('Check Stock'),
        automaticallyImplyLeading: false,
        backgroundColor: Color.fromARGB(255, 1, 73, 133),
        actions: <Widget>[
          IconButton(
            icon: Icon(
              Icons.home,
              color: Colors.blue.shade100,
            ),
            onPressed: () {
              Navigator.pop(context, true);
            },
          )
        ],
      ),
      body: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Form(
              child: ListView(
            children: <Widget>[
              SizedBox(height: 5),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Text(
                    sStatus,
                    style: TextStyle(
                      color: statusErr ? Colors.red : Colors.green,
                    ),
                  )
                ],
              ),
              SizedBox(height: 10.00),
              Visibility(
                visible: _CheckBL,
                child: Text(
                  '             Check No. Not match on List.',
                  style: TextStyle(
                    color: Colors.red,
                  ),
                ),
              ),
              SizedBox(height: 2.00),
              TextFormField(
                controller: TextEditingController(text: barcode),
                focusNode: myFocusNode,
                autofocus: true,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                ),
                decoration: InputDecoration(
                  //fillColor: Colors.green.shade50,
                  border: UnderlineInputBorder(),
                  filled: true,
                  enabled: true,
                  icon: Icon(
                    Icons.sticky_note_2,
                    color: Colors.blueGrey,
                    size: 30.0,
                  ),
                  // hintText: 'Scan Check No?',
                  labelText: 'Scan Check No :',
                ),
                keyboardType: TextInputType.text,
                onFieldSubmitted: (String value) async {
                  final SharedPreferences prefs =
                      await SharedPreferences.getInstance();
                  prefs.setString('CheckNo', value);
                  setState(() {
                    barcode = value;
                  });
                  myFocusNode2.requestFocus();
                  // getDataDisplay(dbs.checkNo);
                },
              ),
              SizedBox(height: 10.00),
              TextFormField(
                controller: TextEditingController(text: location),
                focusNode: myFocusNode2,
                autofocus: true,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                ),
                decoration: InputDecoration(
                  //fillColor: Colors.green.shade50,
                  border: UnderlineInputBorder(),
                  filled: true,
                  enabled: true,
                  icon: Icon(
                    Icons.local_activity,
                    color: Colors.blueGrey,
                    size: 30.0,
                  ),
                  // hintText: 'Input Location (Zone)',
                  labelText: 'Input Location (Zone) :',
                ),
                keyboardType: TextInputType.text,
                onFieldSubmitted: (String value) async {
                  final SharedPreferences prefs =
                      await SharedPreferences.getInstance();
                  prefs.setString('Location', value);
                  location = value;
                  setState(() {
                    location = value;
                  });
                },
              ),
              SizedBox(height: 10.00),
              SizedBox(height: 40.00),
            ],
          )),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color.fromARGB(255, 1, 73, 133),
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.navigate_next),
            label: 'Next Step',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.check,
            ),
            label: 'Check Data',
            backgroundColor: Colors.orangeAccent,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.clear_all),
            label: 'Clear',
          ),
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

/////////////////////////////////Function//////////////////////////////////
  Future<void> getDataDisplay(String value) async {
    Future.delayed(Duration(milliseconds: 1000), () {
      // Do something
    });

    if (await checkStockNo(value)) {
      setState(() {
        _CheckBL = false;
      });
      //if check ok//
      nextPage();
    } else {
      _clearData();
    }
  }

  void nextPage() {
    Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CheckStock2(
            tobj: barcode,
            loc: location,
          ),
        ));
  }

  void _onItemTapped(int index) {
    _selectedIndex = index;
    setState(() {
      _selectedIndex = index;
    });

    if (index == 1) {
      //Icon 2
      statusErr = false;
    } else if (index == 2) {
      //Icon 3
      _clearData();
    } else if (index == 0) {
      //Icon 1
      getDataDisplay(barcode);
    }
  }

/////////////////////////////////////////////////function////////////////////////////////////////////////////////////////////////////
  //Step 1
  Future<bool> checkStockNo(String value) async {
    bool rt = false;
    String err = "";
    String cno = "";
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    if (value != '') {
      DBData dbs = DBData();
      String apiUrl = dbs.url + 'Stock/GetNo';
      if (true) {
        var body = jsonEncode(
            {'pCheckNo': '$value', 'pStatus': '', 'pRemark': '', 'pid': 0});
        final response = await http.post(
          Uri.parse(apiUrl),
          headers: {"Content-Type": "application/json"},
          body: body,
        );
        if (response.statusCode == 200) {
          Map<String, dynamic> data = jsonDecode(response.body);
          err = data['pRemark'];
          cno = data['pCheckNo'];
          print(data['pStatus']);
          if (data['pStatus'] == "OK") {
            rt = true;
            setState(() {
              barcode = cno;
              prefs.setString('CheckNo', cno);
              CountA += 1;
            });
          }
        }
      }
      if (!rt) {
        setState(() {
          barcode = '';
          _CheckBL = true;
          dbs.checkNo = '';
          prefs.setString('CheckNo', "");
          CountA = 0;
        });
      }
    }

    return rt;
  }

//////////////////////////////////////////////////////////
  void showInSnackBar(String value) {}

  void setValueAsstCode1(String value) {
    if (value != '') {
      setState(() {
        barcode = value;
      });
    }
  }

  Future<String> _clearData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      barcode = "";
      statusErr = false;
      sStatus = "";
      checkby = "";
      iQty = 0;
      qtyNew = 0;
      remark = "";
      location = "";
      myFocusNode.requestFocus();
      dbs.checkNo = "";
      CountA = 0;
      prefs.setString('CheckNo', "");
      prefs.setString('Location', "");
    });
    return "";
  }
}
