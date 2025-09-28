// ignore_for_file: prefer_interpolation_to_compose_strings, prefer_const_constructors

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:audioplayers/audioplayers.dart';
import 'package:barcodeapp/Classdb/ClassTag.dart';
import 'package:barcodeapp/apiCall/api_Sparpart.dart';
import 'package:barcodeapp/content/Sparepart/sparepart5.dart';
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
class SparePart4 extends StatefulWidget {
  String tobj = "";
  String part2 = "";
  double qtyU = 0;
  SparePart4(
      {Key? key, required this.tobj, required this.part2, required this.qtyU})
      : super(key: key);
  //SparePart3({Key? key}) : super(key: key);

  @override
  SparePart4State createState() => SparePart4State();
}

class SparePart4State extends State<SparePart4> {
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
    scanNode.requestFocus();
    setState(() {
      scanTAG = '';
    });
  }

  @override
  initState() {
    super.initState();
    myFocusNode = FocusNode();
    myFocusNode2 = FocusNode();
    setState(() {
      iQty = widget.qtyU;
      wo = widget.tobj;
      partCheck = widget.part2;
      partNo = widget.part2;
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
  }

  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: Text('List Part Check'),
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
              Icons.arrow_back,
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
        Row(
          children: [
            MyText('  WO No.: ', 12, Colors.black),
            MyText2(wo, 12, Color.fromARGB(255, 1, 89, 161)),
            MyText('  Part No : ', 12, Colors.black),
            MyText2(partCheck, 12, Color.fromARGB(255, 1, 89, 161)),
          ],
        ),
        SizedBox(height: 5),
        // Container(
        //   padding: EdgeInsets.all(2),
        //   decoration: BoxDecoration(
        //     color: Colors.yellow[100],
        //     border: Border.all(
        //       width: 0.9,
        //       color: Colors.blue,
        //     ),
        //     borderRadius: BorderRadius.circular(2),
        //   ),
        //   child: Row(
        //     children: [
        //       Icon(Icons.qr_code),
        //       Text('   '),
        //       InputWithKeyboardControl(
        //         focusNode: scanNode,
        //         onSubmitted: (value) async {
        //           await addTag(value);
        //           setState(() {
        //             scanTAG = "";
        //             // scanNode.requestFocus();
        //           });
        //         },
        //         autofocus: true,
        //         controller: TextEditingController(text: scanTAG),
        //         width: 200,
        //         startShowKeyboard: false,
        //         buttonColorEnabled: Colors.blue,
        //         buttonColorDisabled: Colors.black,
        //         underlineColor: Color.fromARGB(255, 0, 21, 39),
        //         showUnderline: true,
        //         showButton: true,
        //       ),
        //     ],
        //   ),
        // ),
        SizedBox(
          height: 1,
        ),
        Container(
          height: 30,
          color: qtyNew > iQty ? Colors.red : Colors.blueGrey,
          child: Row(
            children: [
              Text(
                '  List Part  => ' +
                    qtyNew.toStringAsFixed(0) +
                    " / " +
                    iQty.toStringAsFixed(0) +
                    " ",
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
              MyText('   สามารถคลิกที่แถวเพื่อแก้ไข', 10, Colors.white),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
              child: Container(
            //color: Colors.white,
            padding: const EdgeInsets.all(0),
            child: Column(
              children: <Widget>[
                getListCheckPart2(listguide),
              ],
            ),
          )),
        ),
      ]),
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
      clearData();
    } else if (index == 2) {
      //Icon 3
    } else if (index == 0) {
      //Icon 1
      showSneckBarCallmessage("WO OK", Colors.green, 2);
      //nextPage();
    }
  }

/////////////////////////////////////////////////function////////////////////////////////////////////////////////////////////////////
  //Step 1
  ListView getListCheckPart2(List<ListSparePart> listg) {
    return ListView.builder(
      primary: false,
      shrinkWrap: true,
      itemCount: listg.length,
      itemBuilder: (context, index) => SizedBox(
        height: 65.0,
        child: InkWell(
          onDoubleTap: () async {
            // dbs.checkNo = listwo[index].wONo.toString();
            nextPageP(
                listg[index].pKTAG.toString(),
                listg[index].partNo.toString(),
                listg[index].quantity!,
                listg[index].id!);
          },
          child: Container(
            padding: const EdgeInsets.all(2),
            decoration: myBoxDecoration3(index),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 5.0,
                ),
                Row(
                  children: [
                    MyText(" No.:  ", 12, Colors.black),
                    MyText2(
                        listg[index].rowNumber.toString(), 12, Colors.black),
                    MyText("    Part No. :  ", 12, Colors.black),
                    MyText2(listg[index].partNo.toString(), 12, Colors.black),
                    MyText("    Input Qty :  ", 12, Colors.black),
                    MyText2(listg[index].quantity.toString(), 12,
                        Color.fromARGB(255, 2, 99, 179)),
                  ],
                ),
                const SizedBox(
                  height: 5.0,
                ),
                Row(
                  children: [
                    MyText(' Lot No: ', 11, Colors.black),
                    MyText2(listg[index].lotNo.toString(), 11, Colors.red),
                    MyText('  Scan By: ', 11, Colors.black),
                    MyText(listg[index].scanBy.toString(), 11, Colors.black),
                    // MyText('  Scan Date: ', 11, Colors.black),
                    MyText(
                        " " + listg[index].scanDate.toString().substring(0, 16),
                        11,
                        Colors.black),
                  ],
                ),
                const SizedBox(
                  height: 5.0,
                ),
                Row(
                  children: [
                    MyText(' TAG: ', 11, Colors.black),
                    Text(
                      listg[index].pKTAG.toString(),
                      style: textStyle4(10),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> addTag(String value) async {
    //call next page//
    //Check WO// TAG Q

    String part1x = "";
    double qqty = 0;
    String stat = "";
    if (value != "") {
      List<String> spl = value.split(',');
      if (spl.length == 8) {
        //OK//
        part1x = spl[6];
        qqty = double.parse(spl[2]);

        if (qqty <= 0) {
          errCheck('Quantity Invalid! or = 0!!');
        }
        // else if (partNo != part1x) {
        //   errCheck('Part No Not Match!!');
        // }
        // else if ((qqty + qtyNew) > iQty) {
        //   errCheck('Over Quantity!!');
        // }
        else {
          //OK
          stat = await apiCheckTAG(wo, partNo, value, qqty);
          if (stat == "") {
            showSneckBarCallmessage('Insert Completed.', Colors.green, 2);
          } else {
            errCheck(stat);
          }
        }
      } else {
        errCheck('Invalid Tag!!');
      }
      getRequests();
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

  void nextPageP(String tag, String part, double qty, int id) {
    //showSneckBarCallmessage("WO OK", Colors.green, 2);
    Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SparePart5(
            pWONo: wo,
            part2: part,
            idq: id,
            uqty: qty,
            pTag: tag,
          ),
        )).then((val) => val ? getRequests() : null);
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
}
