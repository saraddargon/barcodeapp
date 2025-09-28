// ignore_for_file: prefer_interpolation_to_compose_strings, prefer_const_constructors

import 'dart:async';
import 'dart:convert';
import 'package:barcodeapp/Classdb/ClassTag.dart';
import 'package:barcodeapp/apiCall/api_Sparpart.dart';
import 'package:barcodeapp/content/Sparepart/checkData.dart';
import 'package:barcodeapp/content/Sparepart/sparepart3.dart';
import 'package:barcodeapp/content/Sparepart/sparepart4.dart';
import 'package:barcodeapp/content/Sparepart/widgetStyle.dart';
import 'package:barcodeapp/content/checkstock/dialog_show.dart';
import 'package:barcodeapp/global.dart';
import 'package:barcodeapp/model/sqlmanament.dart';
import 'package:flutter/material.dart';
import 'package:flutter_launcher_icons/xml_templates.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ignore: must_be_immutable
class SparePart2 extends StatefulWidget {
  String tobj = "";
  //Packing({Key? key, required this.tobj}) : super(key: key);
  SparePart2({Key? key}) : super(key: key);

  @override
  SparePart2State createState() => SparePart2State();
}

class SparePart2State extends State<SparePart2> {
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
  int QtyCountA = 0;
  int QtycountB = 0;
  double qtyNew = 0;
  String sStatus = "";
  String wo = "";
  String lotNo = "";
  String partNo = "";
  String partName = "";
  int snp = 0;
  String lineName = "";
  var f = NumberFormat("###,###", "en_US");
  List<ListBOM> listBom = <ListBOM>[];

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

  void loadValueWO() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    await apiLoadWO(prefs.getString('pWO')!);
    List<ListBOM> listBom2 = <ListBOM>[];
    listBom2 = await apiLoadBOM(prefs.getString('pWO')!);
    //ListBom

    String nameS = prefs.getString('pDesc')!;
    if (prefs.getString('pDesc')!.length > 33) {
      nameS = prefs.getString('pDesc')!.substring(0, 33) + "..";
    }
    int iq = 0;
    iq = checklistBom(listBom2);
    setState(() {
      QtyCountA = listBom2.length;
      QtycountB = iq;
      listBom = listBom2;
      iQty = prefs.getDouble('pQty')!;
      wo = prefs.getString('pWO')!;
      lotNo = prefs.getString('pLot')!;
      partNo = prefs.getString('pPart')!;
      partName = nameS;
      snp = prefs.getInt('pSNP')!;
      lineName = prefs.getString('pLine')!;
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: Text('Detail Supply Part'),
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
            height: 10.0,
          ),
          //Step 1
          Row(
            children: [
              Text(
                '  WO No : ',
                style: textStyle1(),
              ),
              Text(
                wo,
                style: textStyle2(),
              ),
              Text(
                '  Quantity : ',
                style: textStyle1(),
              ),
              Text(
                f.format(iQty).toString(),
                style: textStyle3(),
              ),
              Text(
                '  Lot No : ',
                style: textStyle1(),
              ),
              Text(
                lotNo,
                style: textStyle2(),
              ),
            ],
          ),
          SizedBox(
            height: 10.0,
          ),
          //Step 2
          Row(
            children: [
              Text(
                '  Part No. : ',
                style: textStyle4(11),
              ),
              Text(
                partNo,
                style: textStyle5(12, Colors.black),
              ),
              Text(
                '  ',
                style: textStyle4(11),
              ),
              Text(
                partName + " ",
                style: textStyle4(11),
              ),
            ],
          ),
          SizedBox(
            height: 10.0,
          ),
          //Step 3
          Row(
            children: [
              /////////////////////////

              Text(
                '  Line : ',
                style: textStyle1(),
              ),
              Text(
                lineName,
                style: textStyle2(),
              ),
              Text(
                '  SNP : ',
                style: textStyle1(),
              ),
              Text(
                snp.toStringAsFixed(0),
                style: textStyle3(),
              ),
              // Text('            '),
              // Flexible(
              //   fit: FlexFit.tight,
              //   child: Row(
              //     crossAxisAlignment: CrossAxisAlignment.end,
              //     children: [
              //       SizedBox(
              //         height: 25,
              //         child: IconButton(
              //           onPressed: () {},
              //           icon: Icon(
              //             Icons.qr_code,
              //             color: const Color.fromARGB(255, 0, 29, 53),
              //           ),
              //         ),
              //       ),
              //       MyText('Scan', 12, Colors.black),
              //     ],
              //   ),
              // ),
              //////////////////////////
            ],
          ),
          SizedBox(height: 10),
          Container(
            height: 30,
            color: Colors.black,
            child: Row(
              children: [
                Text(
                  '  List Check Part',
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
                Text(
                  '  [ Count ] = ' +
                      QtycountB.toString() +
                      "/" +
                      QtyCountA.toString(),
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
                  getListCheckPart2(listBom),
                ],
              ),
            )),
          ),
        ],
      ),
      // extendBody: false,
      // bottomNavigationBar: BottomNavigationBar(
      //   backgroundColor: Color.fromARGB(255, 1, 73, 133),
      //   items: const <BottomNavigationBarItem>[
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.navigate_next),
      //       label: 'Scan Check',
      //     ),
      //     // BottomNavigationBarItem(
      //     //   icon: Icon(
      //     //     Icons.check,
      //     //   ),
      //     //   label: 'Check Data',
      //     //   backgroundColor: Colors.orangeAccent,
      //     // ),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.clear_all),
      //       label: 'Clear',
      //     ),
      //   ],
      //   selectedLabelStyle: TextStyle(fontSize: 16),
      //   unselectedLabelStyle: TextStyle(fontSize: 12),
      //   unselectedItemColor: Colors.white,
      //   currentIndex: _selectedIndex,
      //   selectedItemColor: Colors.orange[200],
      //   onTap: _onItemTapped,
      // ),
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
  ListView getListCheckPart2(List<ListBOM> listBom) {
    return ListView.builder(
      primary: false,
      shrinkWrap: true,
      itemCount: listBom.length,
      itemBuilder: (context, index) => SizedBox(
        height: 85.0,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onDoubleTap: () async {
                // dbs.checkNo = listwo[index].wONo.toString();
                nextPageP(
                    listBom[index].partNo.toString(), listBom[index].qTY!);
              },
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: myBoxDecoration2(index),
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
                            listBom[index].lno.toString(), 12, Colors.black),
                        MyText("    Status :  ", 12, Colors.black),
                        Text(
                          listBom[index].status.toString(),
                          style: textStyleCon(
                              12, listBom[index].status.toString()),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 5.0,
                    ),
                    Row(
                      children: [
                        Text(
                          ' Part: ',
                          style: textStyle4(12),
                        ),
                        Text(
                          listBom[index].partNo.toString(),
                          style: textStyle5(12, Colors.black),
                        ),
                        Text(
                          '  Use Qty: ',
                          style: textStyle4(12),
                        ),
                        Text(
                          f.format(listBom[index].qTY).toString(),
                          style: textStyle5(12, Colors.black),
                        ),
                        Text(
                          ' Check Qty: ',
                          style: textStyle4(12),
                        ),
                        Text(
                          f.format(listBom[index].scanQty).toString(),
                          style: textStyle5(12, Colors.green),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 5.0,
                    ),
                    Row(
                      children: [
                        Text(
                          ' ',
                          style: textStyle4(12),
                        ),
                        Text(
                          listBom[index].partName.toString(),
                          style: textStyle4(12),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 5.0,
                    ),
                    Row(
                      children: [
                        MyText(' Inventory : ', 12, Colors.black),
                        MyText2(
                            f.format(listBom[index].qtyStock), 12, Colors.blue),
                        MyText(' On Delay. : ', 11, Colors.black),
                        MyText2(f.format(listBom[index].qtyOnDelay), 12,
                            Colors.blue),
                        MyText(' On Delay : ', 11, Colors.black),
                        MyText2(f.format(listBom[index].qtyOnDelay), 12,
                            Colors.blue),
                        MyText(' On Pur. : ', 11, Colors.black),
                        MyText2(
                            f.format(listBom[index].qtyOnPur), 12, Colors.blue),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Flexible(
              fit: FlexFit.tight,
              child: Container(
                decoration: myBoxDecoration2(index),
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
                          height: 25,
                          child: IconButton(
                              onPressed: () {
                                /// Guide Lot//
                                ///  print(listBom[index].partNo.toString());
                                nextPageG(listBom[index].partNo.toString());
                              },
                              icon: Icon(
                                Icons.view_in_ar,
                                color: Colors.brown,
                              )),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        SizedBox(
                          height: 50,
                          child: IconButton(
                              onPressed: () {
                                //List Part Scan/
                                // print(listBom[index].partNo.toString());
                                nextPageP(listBom[index].partNo.toString(),
                                    listBom[index].qTY!);
                              },
                              icon: Icon(
                                Icons.view_list,
                                color: Colors.blueAccent,
                              )),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

//Refresh
  Future<void> reFresh() async {
    List<ListBOM> listBom2 = <ListBOM>[];
    listBom2 = await apiLoadBOM(dbs.checkNo);
    int iq = 0;
    iq = checklistBom(listBom2);
    setState(() {
      listBom = listBom2;
      QtyCountA = listBom2.length;
      QtycountB = iq;
    });
  }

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
