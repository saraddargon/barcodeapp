// ignore_for_file: prefer_interpolation_to_compose_strings, prefer_const_constructors

import 'dart:async';
import 'dart:convert';
import 'package:barcodeapp/apiCall/api_Sparpart.dart';
import 'package:barcodeapp/content/Sparepart/sparepart2.dart';
import 'package:barcodeapp/content/Sparepart/sparepart2A1.dart';
import 'package:barcodeapp/content/checkstock/dialog_show.dart';
import 'package:barcodeapp/global.dart';
import 'package:barcodeapp/model/sqlmanament.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ignore: must_be_immutable
class SparePart1 extends StatefulWidget {
  String tobj = "";
  //Packing({Key? key, required this.tobj}) : super(key: key);
  SparePart1({Key? key}) : super(key: key);

  @override
  SparePart1State createState() => SparePart1State();
}

class SparePart1State extends State<SparePart1> {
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
  String Location = "";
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
  getRequests() async {
    // setState(() {
    //   barcode = "";
    //   myFocusNode.requestFocus();
    // });
  }

  @override
  initState() {
    //SystemChannels.textInput.invokeMethod('TextInput.hide');
    super.initState();
    myFocusNode = FocusNode();
    myFocusNode2 = FocusNode();
    if (dbs.users != "") {}
    //FocusManager.instance.primaryFocus.unfocus();
    //FocusScope.of(context).unfocus();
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
        title: Text('Check Supply Part'),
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
                  '             WONo. Not match on List.',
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
                  labelText: 'Scan WO No :',
                ),
                keyboardType: TextInputType.text,
                onFieldSubmitted: (String value) {
                  setState(() {
                    dbs.checkNo = value;
                    barcode = value;
                  });
                  checkWONO(value);

                  // getDataDisplay(dbs.checkNo);
                },
              ),
              SizedBox(height: 10.00),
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
          // BottomNavigationBarItem(
          //   icon: Icon(
          //     Icons.check,
          //   ),
          //   label: 'Check Data',
          //   backgroundColor: Colors.orangeAccent,
          // ),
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
  void nextPage() {
    //showSneckBarCallmessage("WO OK", Colors.green, 2);
    Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SparePart2A1(),
        )).then((val) => val ? getRequests() : null);
  }

  void _onItemTapped(int index) {
    _selectedIndex = index;
    setState(() {
      _selectedIndex = index;
    });

    if (index == 1) {
      //Icon 2
      clearData();
    } else if (index == 2) {
      //Icon 3
    } else if (index == 0) {
      //Icon 1
      //showSneckBarCallmessage("WO OK", Colors.green, 2);
      nextPage();
    }
  }

/////////////////////////////////////////////////function////////////////////////////////////////////////////////////////////////////
  //Step 1
  Future<void> checkWONO(String value) async {
    String sta = "";
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    if (value != '') {
      var body = jsonEncode({'pWONo': '$value', 'pStatus': ''});
      sta = await apiCheckWO(body);
      if (sta == "OK") {
        setState(() {
          prefs.setString("pWO", value);
          //apiLoadWO(value);

          ///dbs.checkNo = value;
        });
        nextPage();
      } else {
        prefs.setString("pWO", "");
        showSneckBarCallmessage("WO Invalid!", Colors.red, 2);
        clearData();
      }
    }
  }

//////////////////////////////////////////////////////////

  Future<String> clearData() async {
    setState(() {
      barcode = "";
      statusErr = false;
      sStatus = "";
      checkby = "";
      iQty = 0;
      qtyNew = 0;
      remark = "";
      Location = "";
      myFocusNode.requestFocus();
      dbs.checkNo = "";
      CountA = 0;
    });
    return "";
  }

  void showCallmessage(
      String hText, String lText, Color? coHeader, Color? coLine) {
    showMessage(context, hText, lText, coHeader, coLine);
  }

  void showSneckBarCallmessage(String hText, Color coHeader, int showSec) {
    sneckBar(context, hText, coHeader, showSec);
  }
}
