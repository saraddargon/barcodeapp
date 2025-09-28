// ignore_for_file: prefer_interpolation_to_compose_strings, prefer_const_constructors, use_build_context_synchronously

import 'dart:async';
import 'dart:convert';
import 'package:audioplayers/audioplayers.dart';
import 'package:barcodeapp/Classdb/ClassTag.dart';
import 'package:barcodeapp/apiCall/api_Sparpart.dart';
import 'package:barcodeapp/content/Sparepart/checkData.dart';
import 'package:barcodeapp/content/Sparepart/widgetStyle.dart';
import 'package:barcodeapp/content/checkstock/dialog_show.dart';
import 'package:barcodeapp/global.dart';
import 'package:barcodeapp/model/sqlmanament.dart';
import 'package:flutter/material.dart';
import 'package:flutter_launcher_icons/xml_templates.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ignore: must_be_immutable
class SparePart3 extends StatefulWidget {
  String tobj = "";
  SparePart3({Key? key, required this.tobj}) : super(key: key);
  //SparePart3({Key? key}) : super(key: key);

  @override
  SparePart3State createState() => SparePart3State();
}

class SparePart3State extends State<SparePart3> {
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
  String wo = "";
  String lotNo = "";
  String partNo = "";
  String partCheck = "";
  int snp = 0;
  String lineName = "";
  var f = NumberFormat("###,###", "en_US");
  List<GuideLot> listguide = <GuideLot>[];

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
    setState(() {
      partCheck = widget.tobj;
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
    List<GuideLot> listguide2 = <GuideLot>[];
    listguide2 = await apiGuideLot(partCheck);
    //ListBom
    setState(() {
      listguide.clear();
      listguide = listguide2;
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: Text('Guide Part'),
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
          height: 10.0,
        ),
        //Step 1
        Row(
          children: [
            Text(
              '  Part No : ',
              style: textStyle1(),
            ),
            Text(
              partCheck,
              style: textStyle2(),
            ),
          ],
        ),
        SizedBox(height: 10),
        Container(
          height: 30,
          color: Colors.blueGrey,
          child: Row(
            children: const [
              Text(
                '  List  Lot Remainning',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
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
  ListView getListCheckPart2(List<GuideLot> listg) {
    return ListView.builder(
      primary: false,
      shrinkWrap: true,
      itemCount: listg.length,
      itemBuilder: (context, index) => SizedBox(
        height: 55.0,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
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
                      MyText2(listg[index].lno.toString(), 12, Colors.black),
                      MyText("    Part No. :  ", 12, Colors.black),
                      MyText2(listg[index].itemNo.toString(), 12, Colors.black),
                    ],
                  ),
                  const SizedBox(
                    height: 5.0,
                  ),
                  Row(
                    children: [
                      MyText(' Lot No: ', 12, Colors.black),
                      Text(
                        listg[index].lotNo.toString(),
                        style: textStyle5(12, Colors.black),
                      ),
                      Text(
                        '  Remain Qty: ',
                        style: textStyle4(12),
                      ),
                      Text(
                        f.format(listg[index].remainingQuantity).toString(),
                        style: textStyle5(12, Color.fromARGB(255, 3, 82, 146)),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 5.0,
                  ),
                ],
              ),
            ),
            Flexible(
              fit: FlexFit.tight,
              child: Container(
                decoration: myBoxDecoration3(index),
                padding: const EdgeInsets.all(2.0),
                child: Column(
                  //  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        SizedBox(
                          height: 50,
                          child: IconButton(
                              onPressed: () async {
                                /// Guide Lot//
                                //  print('A->' + listg[index].lotNo.toString());

                                ///
                                //  final SharedPreferences prefs =
                                //      await SharedPreferences.getInstance();
                                // prefs.setString("pWOTAG", "");
                                //  prefs.setString("pwoCheck", "Insert");
                                //  nextPageG(listBom[index].partNo.toString());
                                await selectLot(
                                    listg[index].lotNo.toString(),
                                    listg[index].remainingQuantity!,
                                    listg[index].itemNo!);
                              },
                              icon: Icon(
                                Icons.verified_user,
                                color: Colors.blue.shade800,
                              )),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

//Refresh
  // Future<void> reFresh() async {
  //   List<ListBOM> listBom2 = <ListBOM>[];
  //   listBom2 = await apiLoadBOM(dbs.checkNo);
  //   int iq = 0;
  //   iq = checklistBom(listBom2);
  //   setState(() {
  //     listBom = listBom2;
  //     QtyCountA = listBom2.length;
  //     QtycountB = iq;
  //   });
  // }

  // void nextPage() {
  //   //showSneckBarCallmessage("WO OK", Colors.green, 2);
  //   Navigator.push(
  //       context,
  //       MaterialPageRoute(
  //         builder: (context) => SparePart2(),
  //       )).then((val) => val ? getRequests() : null);
  // }

  Future<void> selectLot(String value, double rmq, String part) async {
    //print(value);
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String ptag1 = "MN," +
        prefs.getString("pWOTAG")! +
        "," +
        rmq.toStringAsFixed(0) +
        "," +
        rmq.toStringAsFixed(0) +
        "," +
        value +
        ",1of1," +
        part +
        ',manual';

    showMessageUpdate(ptag1, 'ต้องการเลือก TAG Manual?',
        'Select this Lot ' + value, Colors.blue, Colors.pink);
    //Add Tag//
  }

////CheckWONO
  Future<void> checkWONO(String value) async {
    String sta = "";
    //print(value);
    if (value != '') {
      var body = jsonEncode({'pWONo': '$value', 'pStatus': ''});
      sta = await apiCheckWO(body);
      if (sta == "OK") {
        setState(() {
          dbs.checkNo = value;
        });

        //  Navigator.pop(context, true);
        // nextPage();
      } else {
        showSneckBarCallmessage("WO Invalid!", Colors.red, 2);
        // clearData();
      }
    }
  }

//////////////////////////////////////////////////////////

  Future<void> showMessageUpdate(String tag, String showHeader,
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
                // updateTag();
                addTag(tag);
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
        wo = spl[1];
        print(value);

        if (qqty <= 0) {
          errCheck('Quantity Invalid! or = 0!!');
        } else {
          //OK
          stat = await apiCheckTAG(wo, part1x, value, qqty);
          if (stat == "") {
            showSneckBarCallmessage('Insert Completed.', Colors.green, 2);
            Navigator.pop(context, true);
          } else {
            errCheck(stat);
          }
        }
      } else {
        errCheck('Invalid Tag!!');
      }
      // getRequests();
    }
  }

  void errCheck(String value) {
    showSneckBarCallmessage(value, Colors.red, 2);
    AudioPlayer().play(AssetSource('sounds/beep05.wav'));
  }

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
