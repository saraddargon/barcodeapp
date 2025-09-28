// ignore_for_file: prefer_interpolation_to_compose_strings, prefer_const_constructors

import 'dart:async';
import 'dart:convert';
import 'package:audioplayers/audioplayers.dart';
import 'package:barcodeapp/Classdb/ClassTag.dart';
import 'package:barcodeapp/apiCall/api_Sparpart.dart';
import 'package:barcodeapp/content/Sparepart/checkData.dart';
import 'package:barcodeapp/content/Sparepart/sparepart2.dart';
import 'package:barcodeapp/content/Sparepart/sparepart3.dart';
import 'package:barcodeapp/content/Sparepart/sparepart4.dart';
import 'package:barcodeapp/content/Sparepart/widgetStyle.dart';
import 'package:barcodeapp/content/checkstock/dialog_show.dart';
import 'package:barcodeapp/global.dart';
import 'package:barcodeapp/model/sqlmanament.dart';
import 'package:flutter/material.dart';
import 'package:input_with_keyboard_control/input_with_keyboard_control.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ignore: must_be_immutable
class SparePart2A1 extends StatefulWidget {
  String tobj = "";
  //Packing({Key? key, required this.tobj}) : super(key: key);
  SparePart2A1({Key? key}) : super(key: key);

  @override
  SparePart2A1State createState() => SparePart2A1State();
}

class SparePart2A1State extends State<SparePart2A1> {
  final ButtonStyle style = ElevatedButton.styleFrom(
    textStyle: const TextStyle(fontSize: 20),
    elevation: 5.0,
    foregroundColor: Colors.white,
    padding: EdgeInsets.all(20),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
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
  String scanTAG = "";
  String wo = "";
  String lotNo = "";
  String partNo = "";
  String partName = "";
  String remarkH = "";
  int snp = 0;
  String lineName = "";
  bool skp = false;
  bool scanSkp = false;
  String partTx = "";
  List<ListBOM> listBom2 = <ListBOM>[];
  List<ListBOM> listBom3x = <ListBOM>[];
  var f = NumberFormat("###,###", "en_US");
  List<ListBOM> listBom = <ListBOM>[];
  InputWithKeyboardControlFocusNode scanNode =
      InputWithKeyboardControlFocusNode();
  int _selectedIndex = 0;
  static const TextStyle optionStyle = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.bold,
  );
  // ignore: unused_field
  static const List<Widget> _widgetOptions = <Widget>[
    Text('Index 0: Save Data', style: optionStyle),
    Text('Index 1: Scan New', style: optionStyle),
    Text('Index 2: Clear', style: optionStyle),
  ];
  getRequests() async {
    //await reFresh();
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    // if (prefs.getString("pwoCheck") == "Insert") {
    //   print('ssssss');
    //   //Add TAG
    // }
    prefs.setString("pwoCheck", "");
    loadValueWO();
  }

  @override
  initState() {
    super.initState();
    myFocusNode = FocusNode();
    myFocusNode2 = FocusNode();
    scanSkp = false;
    loadValueWO();
  }

  @override
  void dispose() {
    // Clean up the focus node when the Form is disposed.
    myFocusNode.dispose();
    myFocusNode2.dispose();
    super.dispose();
  }

  ////////////////////////////////////////////////////////////////////////////LOAD Value WO//////////////////////////////////////////
  void loadValueWO() async {
    if (!scanSkp) {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await apiLoadWO(prefs.getString('pWO')!);
      String nameS = prefs.getString('pDesc')!;
      if (prefs.getString('pDesc')!.length > 33) {
        nameS = prefs.getString('pDesc')!.substring(0, 33) + "..";
      }
      setState(() {
        wo = prefs.getString('pWO')!;
        iQty = prefs.getDouble('pQty')!;
        lotNo = prefs.getString('pLot')!;
        partNo = prefs.getString('pPart')!;
        partName = nameS;
        snp = prefs.getInt('pSNP')!;
        lineName = prefs.getString('pLine')!;
        remarkH = prefs.getString('pRemarkH')!;
      });
    }

    // if (scanSkp) {
    //   listBom3x.clear();
    //   listBom3x = await apiLoadBOMPart(wo, partTx);
    //   //Find update List //
    //   for (int i = 0; i < listBom.length; i++) {
    //     if (listBom[i].partNo == partTx) {
    //       if (listBom3x.length.toInt() > 0) {
    //         setState(() {
    //           listBom[i].qtyStock = listBom3x[0].qtyStock;
    //           listBom[i].scanQty = listBom3x[0].scanQty;
    //           listBom[i].qtyOnDay = listBom3x[0].qtyOnDay;
    //           listBom[i].qtyOnDelay = listBom3x[0].qtyOnDelay;
    //           listBom[i].qtyOnPur = listBom3x[0].qtyOnPur;
    //           listBom[i].status = listBom3x[0].status;
    //         });
    //       }
    //     }
    //   }
    // } else {
    //   listBom2.clear();
    //   listBom2 = await apiLoadBOM(wo);
    // }
    //ListBom
    listBom2.clear();
    listBom2 = await apiLoadBOM(wo);

    int iq = 0;
    int iq2 = listBom2.length;
    iq = checklistBom(listBom2);
    //print(iq2.toString() + '/' + iq.toString());

    if (skp != true) {
      listBom2 = checklistBomCutStatus(listBom2);
    }

    setState(() {
      QtyCountA = iq2;
      QtycountB = iq;
      listBom = listBom2;
      scanTAG = "";
      scanNode.requestFocus();
    });
  }

  //////////////////////////////////////////////////////////////////////Build/////////////////////////////////////////////
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: Text('Detail Supply Part'),
        automaticallyImplyLeading: false,
        backgroundColor: Color.fromARGB(255, 1, 73, 133),
        actions: <Widget>[
          IconButton(
            icon: Icon(Icons.refresh, color: Colors.blue.shade100),
            onPressed: () {
              //Navigator.pop(context, true);
              setState(() {
                partTx = "";
                // scanSkp = false;
              });
              loadValueWO();
            },
          ),
          IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.blue.shade100),
            onPressed: () {
              Navigator.pop(context, true);
            },
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(height: 5.0),
          //Step 1
          Row(
            children: [
              Text('  WO No : ', style: textStyle1()),
              Text(wo, style: textStyle2()),
              Text('  Quantity : ', style: textStyle1()),
              Text(f.format(iQty).toString(), style: textStyle3()),
              Text('  Lot No : ', style: textStyle1()),
              Text(lotNo, style: textStyle2()),
            ],
          ),
          SizedBox(height: 5.0),
          //Step 2
          Row(
            children: [
              Text('  Part No. : ', style: textStyle4(11)),
              Text(partNo, style: textStyle5(12, Colors.black)),
              Text('  ', style: textStyle4(11)),
              Text(partName + "", style: textStyle4(11)),
            ],
          ),
          SizedBox(height: 5.0),
          //Step 3
          Row(
            children: [
              /////////////////////////
              Text('  Line : ', style: textStyle1()),
              Text(lineName, style: textStyle2()),
              Text('  SNP : ', style: textStyle1()),
              Text(snp.toStringAsFixed(0), style: textStyle3()),
            ],
          ),
          SizedBox(height: 5.0),
          Row(
            children: [
              /////////////////////////
              Text('  Remark : ', style: textStyle1()),
              Text(remarkH, style: textStyle2()),
            ],
          ),
          SizedBox(height: 5),
          Container(
            padding: EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: Colors.yellow[100],
              border: Border.all(width: 0.9, color: Colors.blue),
              borderRadius: BorderRadius.circular(2),
            ),
            child: Row(
              children: [
                Icon(Icons.qr_code),
                Text('   '),
                InputWithKeyboardControl(
                  focusNode: scanNode,
                  onSubmitted: (value) async {
                    await addTag(value);
                    setState(() {
                      scanTAG = "";
                      /////////////////////////////////////////////////////////////////////////////////////////////SCAN TAG////////////////////////////////////////////////////
                    });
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
            color: Colors.black,
            child: Row(
              children: [
                Text(
                  '  List Check Part',
                  style: TextStyle(color: Colors.white),
                ),
                Text(
                  '  [ Count ] = ' +
                      QtycountB.toString() +
                      "/" +
                      QtyCountA.toString(),
                  style: TextStyle(color: Colors.white),
                ),
                MyText('    Show ', 12, Colors.white),
                Checkbox(
                  value: skp,
                  onChanged: (bool? value) {
                    setState(() {
                      skp = value!;
                    });
                  },
                  side: MaterialStateBorderSide.resolveWith(
                    (states) => BorderSide(width: 1.0, color: Colors.white),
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
                child: Column(children: <Widget>[getListCheckPart2(listBom)]),
              ),
            ),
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
  //Step 1 New
  ListView getListCheckPart2(List<ListBOM> listBom) {
    return ListView.builder(
      primary: false,
      shrinkWrap: true,
      itemCount: listBom.length,
      itemBuilder: (context, index) => Padding(
        // Use padding for spacing between items
        padding: const EdgeInsets.symmetric(vertical: 4.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onDoubleTap: () async {
                nextPageP(
                  listBom[index].partNo.toString(),
                  listBom[index].qTY!,
                );
              },
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: myBoxDecoration2(index),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 5.0),
                    Row(
                      children: [
                        MyText(" No.:  ", 12, Colors.black),
                        MyText2(
                          listBom[index].lno.toString(),
                          12,
                          Colors.black,
                        ),
                        MyText("    Status :  ", 12, Colors.black),
                        Text(
                          listBom[index].status.toString(),
                          style: textStyleCon(
                            12,
                            listBom[index].status.toString(),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5.0),
                    Row(
                      children: [
                        Text(' Part: ', style: textStyle4(12)),
                        Text(
                          listBom[index].partNo.toString(),
                          style: textStyle5(12, Colors.black),
                        ),
                        Text('  Use Qty: ', style: textStyle4(12)),
                        Text(
                          f.format(listBom[index].qTY).toString(),
                          style: textStyle5(12, Colors.black),
                        ),
                        Text(' Check Qty: ', style: textStyle4(12)),
                        Text(
                          f.format(listBom[index].scanQty).toString(),
                          style: textStyle5(12, Colors.green),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5.0),
                    Row(
                      children: [
                        Text(' ', style: textStyle4(12)),
                        Text(
                          listBom[index].partName.toString(),
                          style: textStyle4(12),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5.0),
                    Row(
                      children: [
                        MyText(' Inventory : ', 12, Colors.black),
                        MyText2(
                          f.format(listBom[index].qtyStock),
                          12,
                          Colors.blue,
                        ),
                        MyText(' On Delay. : ', 11, Colors.black),
                        MyText2(
                          f.format(listBom[index].qtyOnDelay),
                          12,
                          Colors.blue,
                        ),
                        MyText(' On Pur. : ', 11, Colors.black),
                        MyText2(
                          f.format(listBom[index].qtyOnPur),
                          12,
                          Colors.blue,
                        ),
                        MyText('  On Day : ', 11, Colors.black),
                        MyText2(
                          f.format(listBom[index].qtyOnDay),
                          12,
                          Colors.blue,
                        ),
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
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        SizedBox(
                          height: 33,
                          child: IconButton(
                            onPressed: () async {
                              final SharedPreferences prefs =
                                  await SharedPreferences.getInstance();
                              prefs.setString("pWOTAG", wo);
                              prefs.setString("pwoCheck", "Insert");
                              nextPageG(listBom[index].partNo.toString());
                            },
                            icon: Icon(Icons.view_in_ar, color: Colors.brown),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        SizedBox(
                          height: 50,
                          child: IconButton(
                            onPressed: () {
                              nextPageP(
                                listBom[index].partNo.toString(),
                                listBom[index].qTY!,
                              );
                            },
                            icon: Icon(
                              Icons.view_list,
                              color: Colors.blueAccent,
                            ),
                          ),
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

  //Step 1 Old
  ListView getListCheckPart2x(List<ListBOM> listBom) {
    return ListView.builder(
      primary: false,
      shrinkWrap: true,
      itemCount: listBom.length,
      itemBuilder: (context, index) => SizedBox(
        // height: 85.0,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onDoubleTap: () async {
                // dbs.checkNo = listwo[index].wONo.toString();
                nextPageP(
                  listBom[index].partNo.toString(),
                  listBom[index].qTY!,
                );
              },
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: myBoxDecoration2(index),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 5.0),
                    Row(
                      children: [
                        MyText(" No.:  ", 12, Colors.black),
                        MyText2(
                          listBom[index].lno.toString(),
                          12,
                          Colors.black,
                        ),
                        MyText("    Status :  ", 12, Colors.black),
                        Text(
                          listBom[index].status.toString(),
                          style: textStyleCon(
                            12,
                            listBom[index].status.toString(),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5.0),
                    Row(
                      children: [
                        Text(' Part: ', style: textStyle4(12)),
                        Text(
                          listBom[index].partNo.toString(),
                          style: textStyle5(12, Colors.black),
                        ),
                        Text('  Use Qty: ', style: textStyle4(12)),
                        Text(
                          f.format(listBom[index].qTY).toString(),
                          style: textStyle5(12, Colors.black),
                        ),
                        Text(' Check Qty: ', style: textStyle4(12)),
                        Text(
                          f.format(listBom[index].scanQty).toString(),
                          style: textStyle5(12, Colors.green),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5.0),
                    Row(
                      children: [
                        Text(' ', style: textStyle4(12)),
                        Text(
                          listBom[index].partName.toString(),
                          style: textStyle4(12),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5.0),
                    Row(
                      children: [
                        MyText(' Inventory : ', 12, Colors.black),
                        MyText2(
                          f.format(listBom[index].qtyStock),
                          12,
                          Colors.blue,
                        ),
                        MyText(' On Delay. : ', 11, Colors.black),
                        MyText2(
                          f.format(listBom[index].qtyOnDelay),
                          12,
                          Colors.blue,
                        ),
                        MyText(' On Pur. : ', 11, Colors.black),
                        MyText2(
                          f.format(listBom[index].qtyOnPur),
                          12,
                          Colors.blue,
                        ),
                        MyText('  On Day : ', 11, Colors.black),
                        MyText2(
                          f.format(listBom[index].qtyOnDay),
                          12,
                          Colors.blue,
                        ),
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
                            onPressed: () async {
                              /// Guide Lot//
                              ///  print(listBom[index].partNo.toString());
                              ///
                              final SharedPreferences prefs =
                                  await SharedPreferences.getInstance();
                              prefs.setString("pWOTAG", wo);
                              prefs.setString("pwoCheck", "Insert");
                              nextPageG(listBom[index].partNo.toString());
                            },
                            icon: Icon(Icons.view_in_ar, color: Colors.brown),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        SizedBox(
                          height: 50,
                          child: IconButton(
                            onPressed: () {
                              //List Part Scan/
                              // print(listBom[index].partNo.toString());
                              nextPageP(
                                listBom[index].partNo.toString(),
                                listBom[index].qTY!,
                              );
                            },
                            icon: Icon(
                              Icons.view_list,
                              color: Colors.blueAccent,
                            ),
                          ),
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

  //Add TAG
  Future<void> addTag(String value) async {
    //call next page//
    //Check WO// TAG Q

    String part1x = "";
    double qqty = 0;
    double use2 = 0;
    String stat = "";
    if (value != "") {
      List<String> spl = value.split(',');
      if (spl.length == 8) {
        //OK//
        part1x = spl[6];
        setState(() {
          if (part1x != "") {
            partTx = part1x;
            scanSkp = true;
          }
        });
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
          stat = await apiCheckTAG(wo, part1x, value, qqty);
          if (stat == "") {
            showSneckBarCallmessage('Insert Completed.', Colors.green, 2);
            //Update Data//

            for (int i = 0; i < listBom.length; i++) {
              if ((listBom[i].partNo == part1x) &&
                  (listBom[i].status != "Completed")) {
                if (true) {
                  setState(() {
                    use2 = listBom[i].scanQty! + qqty;
                    // print(listBom[i].partNo.toString() +
                    //     "###:" +
                    //     i.toString() +
                    //     "XX:" +
                    //     use2.toString());
                    listBom[i].scanQty = use2;
                    listBom[i].qtyStock = listBom[i].qtyStock! - qqty;
                    listBom[i].scanQty = use2;
                    if (listBom[i].qTY! <= use2) {
                      listBom[i].status = 'Completed';
                    }
                  });
                  // scanTAG = "";
                  // scanNode.requestFocus();
                }
              }
            }

            ///
          } else {
            errCheck(stat);
          }
        }
      } else {
        errCheck('Invalid Tag!!');
      }
      setSortData();
      //getRequests();
    }
  }

  void setSortData() async {
    // for (int i = 0; i < listBom.length; i++) {}
    List<ListBOM> listBom2 = <ListBOM>[];

    int iq = 0;
    //int iq2 = listBom.length;
    iq = checklistBom(listBom);
    if (true) {
      listBom2 = checklistBomCutStatus(listBom);
    }

    setState(() {
      //QtyCountA = iq2;
      if (QtyCountA > 0) {
        QtycountB = iq;
      }
      listBom = checklistBomSetSort(listBom2);
      scanTAG = "";
      scanNode.requestFocus();
    });
  }

  void errCheck(String value) {
    showSneckBarCallmessage(value, Colors.red, 2);
    AudioPlayer().play(AssetSource('sounds/beep05.wav'));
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
      MaterialPageRoute(builder: (context) => SparePart2()),
    ).then((val) => val ? getRequests() : null);
  }

  void nextPageG(String part) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SparePart3(tobj: part)),
    ).then((val) => val ? getRequests() : null);
  }

  void nextPageP(String part, double uqty) {
    //showSneckBarCallmessage("WO OK", Colors.green, 2);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SparePart4(tobj: wo, part2: part, qtyU: uqty),
      ),
    ).then((val) => val ? getRequests() : null);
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
      //  myFocusNode.requestFocus();
      scanNode.requestFocus();
      dbs.checkNo = "";
      CountA = 0;
    });
    return "";
  }

  void showCallmessage(
    String hText,
    String lText,
    Color? coHeader,
    Color? coLine,
  ) {
    showMessage(context, hText, lText, coHeader, coLine);
  }

  void showSneckBarCallmessage(String hText, Color coHeader, int showSec) {
    sneckBar(context, hText, coHeader, showSec);
  }
}
