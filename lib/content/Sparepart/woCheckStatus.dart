// ignore_for_file: prefer_interpolation_to_compose_strings, prefer_const_constructors

import 'dart:async';
import 'dart:convert';
import 'dart:ffi';
import 'package:audioplayers/audioplayers.dart';
import 'package:barcodeapp/apiCall/api_Sparpart.dart';
import 'package:barcodeapp/content/Sparepart/sparepart2.dart';
import 'package:barcodeapp/content/Sparepart/sparepart3.dart';
import 'package:barcodeapp/content/Sparepart/sparepart4.dart';
import 'package:barcodeapp/content/Sparepart/widgetStyle.dart';
import 'package:barcodeapp/content/checkstock/dialog_show.dart';
import 'package:barcodeapp/content/mainpage2.dart';
import 'package:barcodeapp/global.dart';
import 'package:barcodeapp/model/sqlmanament.dart';
import 'package:flutter/material.dart';
import 'package:input_with_keyboard_control/input_with_keyboard_control.dart';
import 'package:intl/intl.dart';

import '../../Classdb/ClassTag.dart';

// ignore: must_be_immutable
class WOStatus extends StatefulWidget {
  String tobj = "";
  //Packing({Key? key, required this.tobj}) : super(key: key);
  WOStatus({Key? key}) : super(key: key);

  @override
  WOStatusState createState() => WOStatusState();
}

class WOStatusState extends State<WOStatus> {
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
  String woDate = "";
  String finishDate = "";
  String workShipt = "";

  String lotNo = "";
  String partNo = "";
  String desc = "";
  String remarkH = "";
  int snp = 0;
  String lineName = "";
  double pdQty = 0;
  double pdQtyNG = 0;
  double qcQty = 0;
  double qcQtyNG = 0;
  bool skp = false;
  var f = NumberFormat("###,###", "en_US");
  List<WOStatusPX> listWo = <WOStatusPX>[];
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
  }

  @override
  initState() {
    super.initState();
    myFocusNode = FocusNode();
    myFocusNode2 = FocusNode();
    loadValueWO();
  }

  @override
  void dispose() {
    // Clean up the focus node when the Form is disposed.
    myFocusNode.dispose();
    myFocusNode2.dispose();
    super.dispose();
  }

  void cclear() {
    setState(() {
      //wo = "";
      partNo = "";
      desc = "";
      woDate = "";
      finishDate = "";
      lotNo = "";
      iQty = 0;
      remarkH = "";
      workShipt = "";
      lineName = "";
      pdQty = 0;
      pdQtyNG = 0;
      qcQty = 0;
      qcQtyNG = 0;
    });
  }

  void loadValueWO() async {
    List<WOStatusPX> woStatus2 = <WOStatusPX>[];
    cclear();
    listWo.clear();
    if (wo != "") {
      woStatus2 = await apiWOStatus(wo);

      setState(() {
        listWo = woStatus2;
        if (listWo.isNotEmpty) {
          partNo = listWo[0].partNo.toString();
          desc = listWo[0].pDesc.toString();
          woDate = listWo[0].scanDate.toString().substring(0, 10);
          workShipt = listWo[0].dN.toString();
          iQty = listWo[0].quantity!;
          remarkH = listWo[0].remark.toString();
          lotNo = listWo[0].lotNo.toString();
          lineName = listWo[0].itemCat.toString();
          pdQty = listWo[0].pReceipt!;
          pdQtyNG = listWo[0].pNG!;
          qcQty = listWo[0].cOKC!;
          qcQtyNG = listWo[0].cOKC!;
          if (listWo[0].finishDate.toString() != "") {
            finishDate = listWo[0].finishDate.toString().substring(0, 10);
          }
        }
      });
    }
  }

  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: Text('Detail Work Order'),
        automaticallyImplyLeading: false,
        backgroundColor: Color.fromARGB(255, 1, 73, 133),
        actions: <Widget>[
          IconButton(
            icon: Icon(
              Icons.refresh,
              color: Colors.blue.shade100,
            ),
            onPressed: () {
              //Navigator.pop(context, true);
              loadValueWO();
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
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(
            height: 5.0,
          ),
          //Step 1

          Row(
            children: [
              /////////////////////////

              Text(
                '  ให้ทำการ Scan QR WONo. : ',
                style: textStyle1(),
              ),
              Text(
                remarkH,
                style: textStyle2(),
              ),
            ],
          ),
          SizedBox(height: 5),
          Container(
            padding: EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: Colors.yellow[100],
              border: Border.all(
                width: 0.9,
                color: Colors.blue,
              ),
              borderRadius: BorderRadius.circular(2),
            ),
            child: Row(
              children: [
                Icon(Icons.qr_code),
                Text('   '),
                InputWithKeyboardControl(
                  focusNode: scanNode,
                  onSubmitted: (value) async {
                    //await readTag(value);
                    setState(() {
                      wo = value;
                      // scanTAG = "";
                      // scanNode.requestFocus();
                    });
                    loadValueWO();
                  },
                  autofocus: true,
                  controller: TextEditingController(text: scanTAG),
                  width: 200,
                  startShowKeyboard: false,
                  buttonColorEnabled: Colors.blue,
                  buttonColorDisabled: Colors.black,
                  underlineColor: Color.fromARGB(255, 0, 21, 39),
                  showUnderline: true,
                  showButton: true,
                ),
              ],
            ),
          ),
          SizedBox(height: 7),
          Container(
            height: 30,
            color: Colors.blueAccent,
            child: Row(
              children: const [
                Text(
                  '  Status Work Order',
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          //Set List
          Expanded(
            child: SingleChildScrollView(
                child: Container(
              //color: Colors.white,
              padding: const EdgeInsets.all(0),
              child: Column(
                children: <Widget>[
                  Container(
                    color: Colors.white,
                    child: Column(
                      children: [
                        SizedBox(
                          height: 17,
                        ),
                        Row(
                          children: [
                            MyText('    WO No : ', 13, Colors.black),
                            MyText2(wo.toString(), 13,
                                Color.fromARGB(255, 0, 47, 85)),
                          ],
                        ),
                        SizedBox(
                          height: 7,
                        ),
                        Row(
                          children: [
                            MyText('    WO Date : ', 13, Colors.black),
                            MyText2(woDate.toString(), 13,
                                Color.fromARGB(255, 0, 47, 85)),
                          ],
                        ),
                        SizedBox(
                          height: 7,
                        ),
                        Row(
                          children: [
                            MyText('    Part No : ', 13, Colors.black),
                            MyText2(partNo.toString(), 13,
                                Color.fromARGB(255, 0, 47, 85)),
                          ],
                        ),
                        SizedBox(
                          height: 7,
                        ),
                        Row(
                          children: [
                            MyText('    Description : ', 13, Colors.black),
                            MyText2(desc.toString(), 13,
                                Color.fromARGB(255, 0, 47, 85)),
                          ],
                        ),
                        SizedBox(
                          height: 7,
                        ),
                        Row(
                          children: [
                            MyText('    Line Name : ', 13, Colors.black),
                            MyText2(lineName.toString(), 13,
                                Color.fromARGB(255, 0, 47, 85)),
                          ],
                        ),
                        SizedBox(
                          height: 7,
                        ),
                        Row(
                          children: [
                            MyText('    Lot No : ', 13, Colors.black),
                            MyText2(lotNo.toString(), 13,
                                Color.fromARGB(255, 0, 47, 85)),
                          ],
                        ),
                        SizedBox(
                          height: 7,
                        ),
                        Row(
                          children: [
                            MyText('    Quantity : ', 13, Colors.black),
                            MyText2(iQty.toString(), 13,
                                Color.fromARGB(255, 0, 47, 85)),
                          ],
                        ),
                        SizedBox(
                          height: 7,
                        ),
                        Row(
                          children: [
                            MyText('    Remark : ', 13, Colors.black),
                            MyText2(remarkH.toString(), 13,
                                Color.fromARGB(255, 0, 47, 85)),
                          ],
                        ),
                        SizedBox(
                          height: 17,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.blue[50],
                              border: Border.all(
                                width: 0.9,
                                color: Colors.blue,
                              ),
                              borderRadius: BorderRadius.circular(2),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.list_alt),
                                    MyText('    Production  Received : ', 13,
                                        Colors.black),
                                    MyText2(pdQty.toString(), 13, Colors.green),
                                  ],
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                Row(
                                  children: [
                                    Icon(Icons.list_alt),
                                    MyText('    Production (NG) : ', 13,
                                        Colors.black),
                                    MyText2(pdQtyNG.toString(), 13, Colors.red),
                                  ],
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                Row(
                                  children: [
                                    Icon(Icons.list_alt),
                                    MyText(
                                        '    QC Check Qty: ', 13, Colors.black),
                                    MyText2(qcQty.toString(), 13, Colors.blue),
                                  ],
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                Row(
                                  children: [
                                    Icon(Icons.list_alt),
                                    MyText('    QC Check (NG) : ', 13,
                                        Colors.black),
                                    MyText2(qcQtyNG.toString(), 13, Colors.red),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 7,
                        ),
                        Row(
                          children: [
                            MyText('    Finish Date : ', 13, Colors.black),
                            MyText2(finishDate.toString(), 13,
                                Color.fromARGB(255, 0, 47, 85)),
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            )),
          ),
        ],
      ),
      extendBody: false,
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color.fromARGB(255, 1, 73, 133),
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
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
      //   showSneckBarCallmessage("WO OK", Colors.green, 2);
      //nextPage();
      Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MainPage2(),
          ));
    }
  }

  Future<String> getData(int ac) async {
    String value1 = "";
    if (listWo.length > 0) {}
    return value1;
  }
/////////////////////////////////////////////////function////////////////////////////////////////////////////////////////////////////
  //Step 1

//Add TAG
  Future<void> readTag(String value) async {
    String part1x = "";
    double qqty = 0;
    String stat = "";
    if (value != "") {
      getRequests();
    }
  }

  void errCheck(String value) {
    showSneckBarCallmessage(value, Colors.red, 2);
    AudioPlayer().play(AssetSource('sounds/beep05.wav'));
  }

//Refresh

  void nextPage() {
    //showSneckBarCallmessage("WO OK", Colors.green, 2);
    Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SparePart2(),
        )).then((val) => val ? getRequests() : null);
  }

  void nextPageG(String part) {
    //showSneckBarCallmessage("WO OK", Colors.green, 2);
    Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SparePart3(
            tobj: part,
          ),
        )).then((val) => val ? getRequests() : null);
  }

  void nextPageP(String part, double uqty) {
    //showSneckBarCallmessage("WO OK", Colors.green, 2);
    Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SparePart4(
            tobj: wo,
            part2: part,
            qtyU: uqty,
          ),
        )).then((val) => val ? getRequests() : null);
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
        nextPage();
      } else {
        showSneckBarCallmessage("WO Invalid!", Colors.red, 2);
        clearData();
      }
    }
  }

//////////////////////////////////////////////////////////

  Future<String> clearData() async {
    cclear();
    setState(() {
      barcode = "";
      statusErr = false;
      sStatus = "";
      checkby = "";
      iQty = 0;
      qtyNew = 0;
      remark = "";
      dbs.checkNo = "";
      CountA = 0;
      listWo.clear();
      scanTAG = "";
      scanNode.requestFocus();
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
