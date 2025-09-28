// ignore_for_file: prefer_interpolation_to_compose_strings, prefer_const_constructors

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:audioplayers/audioplayers.dart';
import 'package:barcodeapp/Classdb/ClassTag.dart';
import 'package:barcodeapp/apiCall/api_Sparpart.dart';
import 'package:barcodeapp/content/Sparepart/widgetStyle.dart';
import 'package:barcodeapp/content/checkstock/dialog_show.dart';
import 'package:barcodeapp/global.dart';
import 'package:barcodeapp/model/sqlmanament.dart';
import 'package:flutter/material.dart';
import 'package:flutter_launcher_icons/xml_templates.dart';
import 'package:input_with_keyboard_control/input_with_keyboard_control.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ignore: must_be_immutable
class SparePart5 extends StatefulWidget {
  String pWONo = "";
  String part2 = "";
  int idq = 0;
  double uqty = 0;
  String pTag = "";
  SparePart5(
      {Key? key,
      required this.pWONo,
      required this.part2,
      required this.idq,
      required this.uqty,
      required this.pTag})
      : super(key: key);
  //SparePart3({Key? key}) : super(key: key);

  @override
  SparePart5State createState() => SparePart5State();
}

class SparePart5State extends State<SparePart5> {
  final ButtonStyle style = ElevatedButton.styleFrom(
    textStyle: const TextStyle(fontSize: 20),
    elevation: 5.0,
    foregroundColor: Colors.white,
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
  String checkby = "";
  int CountA = 0;
  int idcheck = 0;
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
  double iQty = 0;
  double qtyNew = 0;
  String sStatus = "";
  String scanTAG = "";
  String wo = "";
  String lotNo = "";
  String partNo = "";
  String partCheck = "";
  int snp = 0;
  String lineName = "";
  final player = AudioPlayer();
  var f = NumberFormat("###,###", "en_US");
  List<ListSparePart> listguide = <ListSparePart>[];
  InputWithKeyboardControlFocusNode scanNode =
      InputWithKeyboardControlFocusNode();

  int _selectedIndex = 0;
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
    //await reFresh();
    loadValueWO();
    //scanNode.requestFocus();
  }

  @override
  initState() {
    super.initState();
    myFocusNode = FocusNode();
    myFocusNode2 = FocusNode();
    setState(() {
      idcheck = widget.idq;
      wo = widget.pWONo;
      partCheck = widget.part2;
      partNo = widget.part2;
      scanTAG = widget.pTag;
      iQty = widget.uqty;
    });
    loadValueWO();
  }

  @override
  void dispose() {
    // Clean up the focus node when the Form is disposed.
    myFocusNode.dispose();
    myFocusNode2.dispose();
    super.dispose();
  }

  void loadValueWO() async {
    List<String> pTa = scanTAG.split(',');
    if (pTa.length == 8) {
      setState(() {
        lotNo = pTa[4];
      });
    }
    /*
    List<ListSparePart> listguide2 = <ListSparePart>[];
    listguide2 = await apiSparpart(wo, partCheck);
    //ListBom
    qtyNew = 0;
    for (var rd in listguide2) {
      qtyNew += rd.quantity!;
    }
    setState(() {
      listguide.clear();
      listguide = listguide2;
      if (qtyNew > iQty) {
        sStatus = "Qty Over TAG!!!!";
      }
    });
    */
  }

  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: Text('Detail TAG Scan'),
        automaticallyImplyLeading: false,
        backgroundColor: Color.fromARGB(255, 1, 73, 133),
        actions: <Widget>[
          IconButton(
            icon: Icon(
              Icons.refresh,
              color: Colors.blue.shade100,
            ),
            onPressed: () {
              // Navigator.pop(context, true);
              getRequests();
            },
          ),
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
      body: Column(mainAxisAlignment: MainAxisAlignment.start, children: [
        SizedBox(
          height: 7.0,
        ),
        //Step 1
        SizedBox(height: 3),
        Expanded(
          child: SingleChildScrollView(
            child: Container(
              color: Colors.white,
              padding: EdgeInsets.all(6),
              child: Column(
                children: <Widget>[
                  TextField(
                    readOnly: true,
                    controller: TextEditingController(text: wo),
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                    ),
                    decoration: InputDecoration(
                        labelText: 'WO No.',
                        contentPadding: EdgeInsets.all(8),
                        border: OutlineInputBorder(),
                        enabledBorder: OutlineInputBorder(
                          borderSide:
                              BorderSide(width: 2, color: Colors.blueGrey),
                        ),
                        icon: Icon(
                          Icons.sticky_note_2,
                          color: Colors.blue,
                          size: 30.0,
                        )),
                  ),
                  SizedBox(height: 7),
                  TextField(
                    readOnly: true,
                    controller: TextEditingController(text: partNo),
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                    ),
                    decoration: InputDecoration(
                        labelText: 'Part No.',
                        contentPadding: EdgeInsets.all(8),
                        border: OutlineInputBorder(),
                        enabledBorder: OutlineInputBorder(
                          borderSide:
                              BorderSide(width: 2, color: Colors.blueGrey),
                        ),
                        icon: Icon(
                          Icons.sticky_note_2,
                          color: Colors.blue,
                          size: 30.0,
                        )),
                  ),
                  SizedBox(height: 7),
                  TextField(
                    readOnly: true,
                    maxLines: null,
                    controller: TextEditingController(text: scanTAG),
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                    ),
                    decoration: InputDecoration(
                        labelText: 'TAG',
                        contentPadding: EdgeInsets.all(8),
                        border: OutlineInputBorder(),
                        enabledBorder: OutlineInputBorder(
                          borderSide:
                              BorderSide(width: 2, color: Colors.blueGrey),
                        ),
                        icon: Icon(
                          Icons.sticky_note_2,
                          color: Colors.blue,
                          size: 30.0,
                        )),
                  ),
                  SizedBox(height: 20),
                  TextField(
                    readOnly: true,
                    onSubmitted: (value) {
                      setState(() {
                        lotNo = value;
                      });
                    },
                    controller: TextEditingController(text: lotNo),
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                    ),
                    decoration: InputDecoration(
                        labelText: 'Lot No',
                        contentPadding: EdgeInsets.all(8),
                        border: OutlineInputBorder(),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(width: 2, color: Colors.blue),
                        ),
                        icon: Icon(
                          Icons.sticky_note_2,
                          color: Colors.blue,
                          size: 30.0,
                        )),
                  ),
                  SizedBox(height: 8),
                  TextField(
                    readOnly: false,
                    focusNode: myFocusNode,
                    keyboardType: TextInputType.number,
                    onSubmitted: (value) {
                      setState(() {
                        iQty = double.parse(value);
                      });
                    },
                    controller: TextEditingController(text: iQty.toString()),
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                    ),
                    decoration: InputDecoration(
                      labelText: 'Input Qty',
                      contentPadding: EdgeInsets.all(8),
                      border: OutlineInputBorder(),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(width: 2, color: Colors.blue),
                      ),
                      icon: Icon(
                        Icons.sticky_note_2,
                        color: Colors.blue,
                        size: 30.0,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ]),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color.fromARGB(255, 1, 73, 133),
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.save),
            label: 'Save Update',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.refresh,
            ),
            label: 'Refresh',
            backgroundColor: Colors.amber,
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.delete,
              color: Color.fromARGB(255, 248, 116, 107),
            ),
            label: 'Delete',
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

  void _onItemTapped(int index) {
    _selectedIndex = index;
    setState(() {
      _selectedIndex = index;
    });

    if (index == 1) {
      //Icon 2

      getRequests();
    } else if (index == 2) {
      //Icon 3
      showMessage(
          context, 'Delete Tag', scanTAG, Colors.red, Colors.orange[600]);
    } else if (index == 0) {
      //Icon 1
      showMessageUpdate(
          context,
          'Update Qty on Tag',
          'Update Qty => ' + iQty.toString(),
          Colors.blue[900],
          Colors.green[600]);
    }
  }

/////////////////////////////////////////////////function////////////////////////////////////////////////////////////////////////////
  //Step 1
  Future<void> deleteTag() async {
    String err = "";
    if (idcheck > 0) {
      err = await apiDeleteTAG(wo, idcheck, scanTAG, iQty);
      if (err == "") {
        showSneckBarCallmessage("Delete Completed.", Colors.red, 2);
        Navigator.pop(context, true);
      } else {
        showSneckBarCallmessage("Can not delete. " + err, Colors.red, 2);
      }
    }
  }

  Future<void> updateTag() async {
    String err = "";
    if (idcheck > 0) {
      err = await apiUpdateTag(wo, idcheck, scanTAG, iQty);
      if (err == "") {
        showSneckBarCallmessage("Save Update", Colors.green, 2);
      } else {
        showSneckBarCallmessage("Can not uupdate. " + err, Colors.red, 2);
      }
    }
  }

  void errCheck(String value) {
    showSneckBarCallmessage(value, Colors.red, 2);
    AudioPlayer().play(AssetSource('sounds/beep05.wav'));
  }

////CheckWONO
  Future<void> checkWONO(String value) async {
    String sta = "";
    print(value);
    if (value != '') {
      var body = jsonEncode({'pWONo': '$value', 'pStatus': ''});
      sta = await apiCheckWO(body);
      if (sta == "OK") {
        setState(() {
          dbs.checkNo = value;
        });
        // nextPage();
      } else {
        showSneckBarCallmessage("WO Invalid!", Colors.red, 2);
        clearData();
      }
    }
  }

  void nextPageP(int id) {
    //showSneckBarCallmessage("WO OK", Colors.green, 2);
    // Navigator.push(
    //     context,
    //     MaterialPageRoute(
    //       builder: (context) => SparePart4(
    //         tobj: wo,
    //         part2: part,
    //         qtyU: uqty,
    //       ),
    //     )).then((val) => val ? getRequests() : null);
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

  Future<void> showMessage(BuildContext context, String showHeader,
      String showValue, Color? hdColor, Color? ldColor) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(showHeader, style: TextStyle(color: hdColor)),
          content: SingleChildScrollView(
            child: Column(
              children: <Widget>[
                Text(
                  showValue,
                  style: TextStyle(color: ldColor),
                ),

                ///Text('Would you like to approve of this message?'),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Confirm'),
              onPressed: () async {
                Navigator.of(context).pop();
                deleteTag();
              },
            ),
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> showMessageUpdate(BuildContext context, String showHeader,
      String showValue, Color? hdColor, Color? ldColor) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(showHeader, style: TextStyle(color: hdColor)),
          content: SingleChildScrollView(
            child: Column(
              children: <Widget>[
                Text(
                  showValue,
                  style: TextStyle(color: ldColor),
                ),

                ///Text('Would you like to approve of this message?'),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Confirm'),
              onPressed: () async {
                Navigator.of(context).pop();
                updateTag();
              },
            ),
            TextButton(
              child: const Text('Cancel'),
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
