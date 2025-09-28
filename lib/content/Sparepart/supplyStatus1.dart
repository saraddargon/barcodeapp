// ignore_for_file: prefer_interpolation_to_compose_strings, prefer_const_constructors, use_build_context_synchronously

import 'dart:async';
import 'dart:convert';
import 'package:barcodeapp/Classdb/ClassTag.dart';
import 'package:barcodeapp/apiCall/api_Sparpart.dart';
import 'package:barcodeapp/content/Sparepart/checkData.dart';
import 'package:barcodeapp/content/Sparepart/sparepart2.dart';
import 'package:barcodeapp/content/Sparepart/widgetStyle.dart';
import 'package:barcodeapp/content/checkstock/dialog_show.dart';
import 'package:barcodeapp/global.dart';
import 'package:barcodeapp/model/sqlmanament.dart';
import 'package:flutter/material.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ignore: must_be_immutable
class SupplyStatus1 extends StatefulWidget {
  String tobj = "";
  //Packing({Key? key, required this.tobj}) : super(key: key);
  SupplyStatus1({Key? key}) : super(key: key);

  @override
  SupplyStatus1State createState() => SupplyStatus1State();
}

class SupplyStatus1State extends State<SupplyStatus1> {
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
  String wo = "";
  String lotNo = "";
  String partNo = "";
  String valueText = "";
  String partName = "";
  int snp = 0;
  String lineName = "";
  String dropdownvalue = '';
  List<String> item2 = ['', 'Line1', 'Line2'];

  final TextEditingController textFieldController = TextEditingController();
  List<WOList> listwo = <WOList>[];
  DateTime date1 = DateTime.now();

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
    await reFresh();
  }

  @override
  initState() {
    super.initState();
    myFocusNode = FocusNode();
    myFocusNode2 = FocusNode();
    setDefault();
    //reFresh();
  }

  void setDefault() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    // prefs.setString("dDate", DateTime.now().toString().substring(0, 10));

    List<WOList> listwo1 = <WOList>[];
    String? dDate = prefs.getString("dDate")!;
    int iq = 0;
    listwo1 = await apiWOList(dDate, partNo);
    iq = await check(listwo1);
    List<String> itemx = [''];
    setState(() {
      item2.clear();
      for (var rs in listwo1) {
        if (dropdownvalue == "") {
          dropdownvalue = rs.itemCat.toString();
          itemx.clear();

          itemx.add('');
        }
        itemx.add(rs.itemCat.toString());
        //  item2.add(rs.itemCat.toString());
      }
      if (itemx.isNotEmpty) {
        item2 = itemx.toSet().toList();
      }

      iQty = listwo1.length;
      qtyNew = iq;
      listwo = listwo1;
    });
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
        title: Text('Supply Status'),
        automaticallyImplyLeading: false,
        backgroundColor: Color.fromARGB(255, 1, 73, 133),
        actions: <Widget>[
          IconButton(
            icon: Icon(
              Icons.refresh,
              color: Colors.blue.shade100,
            ),
            onPressed: () async {
              await reFresh();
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
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(5.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
              height: 3.0,
            ),
            //Step 1
            Row(
              children: [
                Text(
                  'โปรดเลือกวันที่เพื่อ ค้นหา : ',
                  style: textStyle4(12),
                ),
              ],
            ),
            SizedBox(
              height: 5.0,
            ),
            //Step 2
            Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                border: Border.all(
                  width: 0.9,
                  color: Colors.blue,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  SizedBox(
                    height: 27,
                    child: TextButton.icon(
                      onPressed: () {
                        DatePicker.showDatePicker(context,
                            showTitleActions: true,
                            minTime: DateTime(2023, 1, 1),
                            maxTime: DateTime(2030, 12, 31), onChanged: (date) {
                          //print('change $date');
                        }, onConfirm: (date) async {
                          //print('confirm $date');
                          setDate(date);
                          setState(() {
                            date1 = date;
                          });
                          await reFresh();
                        }, currentTime: DateTime.now(), locale: LocaleType.th);
                      },
                      icon: Icon(
                        Icons.date_range_rounded,
                        size: 12,
                      ),
                      label: Text(
                        'Date',
                        style: textStyle4(12),
                      ),
                    ),
                  ),
                  Text(
                    '  ' + date1.toString().substring(0, 10) + ' ',
                    style: textStyle4(12),
                  ),
                  SizedBox(
                    height: 27,
                    child: TextButton.icon(
                      onPressed: () async {
                        await displayTextInputDialog(context);
                        await reFresh();
                      },
                      icon: Icon(
                        Icons.text_fields,
                        size: 12,
                      ),
                      label: Text(
                        'Line Name.:',
                        style: textStyle4(12),
                      ),
                    ),
                  ),
                  Text(
                    partNo,
                    style: textStyle4(12),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 3.0,
            ),
            Container(
                height: 25,
                color: Color.fromARGB(255, 33, 77, 99),
                child: Row(
                  children: [
                    Text(
                      '  List WO',
                      style: textStyle6(12, Colors.white),
                    ),
                    Text(
                      '  [ Count List ] = ' +
                          qtyNew.toString() +
                          "/" +
                          iQty.toString(),
                      style: textStyle6(12, Colors.white),
                    ),
                  ],
                )),
            //Set List
            Expanded(
              child: SingleChildScrollView(
                  child: Container(
                //color: Colors.white,
                padding: const EdgeInsets.all(0),
                child: Column(
                  children: <Widget>[
                    getListWO(listwo, context),
                  ],
                ),
              )),
            ),
          ],
        ),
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

  ListView getListWO(List<WOList> listwo, BuildContext context) {
    DBData dbs = DBData();
    //SparePart1 sp1 = SparePart1();
    return ListView.builder(
        primary: false,
        shrinkWrap: true,
        itemCount: listwo.length,
        itemBuilder: (context, index) => SizedBox(
              height: 70.0,
              child: InkWell(
                onDoubleTap: () async {
                  // dbs.checkNo = listwo[index].wONo.toString();
                  nextPage2(context, listwo[index].wONo.toString());
                },
                child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: myBoxDecoration(index),
                    // color: (index % 2) == 1
                    //     ? Colors.white
                    //     : Color.fromARGB(255, 255, 253, 226),
                    child: Column(
                      children: [
                        const SizedBox(
                          height: 5.0,
                        ),
                        Row(
                          children: [
                            Text(
                              ' WONo.: ',
                              style: textStyle4(11),
                            ),
                            Text(
                              listwo[index].wONo.toString(),
                              style: textStyle5(12, Colors.black),
                            ),
                            Text(
                              '      Status: ',
                              style: textStyle4(11),
                            ),
                            Text(
                              listwo[index].checkStatus.toString(),
                              style: textStyleCon(
                                  12, listwo[index].checkStatus.toString()),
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
                              style: textStyle4(11),
                            ),
                            Text(
                              listwo[index].partNo.toString(),
                              style: textStyle5(12, Colors.black),
                            ),
                            Text(
                              '  Use Qty: ',
                              style: textStyle4(11),
                            ),
                            Text(
                              listwo[index].quantity.toString(),
                              style: textStyle5(12, Colors.black),
                            ),
                            Text(
                              ' Lot No: ',
                              style: textStyle4(11),
                            ),
                            Text(
                              listwo[index].lotNo.toString(),
                              style: textStyle5(
                                  12, const Color.fromARGB(255, 3, 82, 146)),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 5.0,
                        ),
                        Row(
                          children: [
                            Text(
                              ' Line Name: ',
                              style: textStyle4(11),
                            ),
                            Text(
                              ' ',
                              style: textStyle4(11),
                            ),
                            Text(
                              listwo[index].itemCat.toString(),
                              style: textStyle5(10, Colors.blue),
                            ),
                            Text(
                              '  ' + listwo[index].description.toString(),
                              style: textStyle5(10, Colors.black),
                            ),
                          ],
                        ),
                      ],
                    )),
              ),
            ));
  }

  void nextPage2(BuildContext context, String pWO) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString("pWO", pWO);
    Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SparePart2(),
        )).then((val) => val ? getRequests() : null);
  }

  void setDate(DateTime date) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString("dDate", date.toString().substring(0, 10));
  }

  Future<void> reFresh() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    List<WOList> listwo1 = <WOList>[];
    String dDate = prefs.getString("dDate")!;
    //date1.toString().substring(0, 10);
    int iq = 0;
    listwo1 = await apiWOList(dDate, partNo);
    iq = await check(listwo1);
    setState(() {
      iQty = listwo1.length;
      qtyNew = iq;
      listwo = listwo1;
    });
  }

  void nextPage() {
    showSneckBarCallmessage("WO OK", Colors.green, 2);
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
      showSneckBarCallmessage("WO OK", Colors.green, 2);
      //nextPage();
    }
  }

  Future<void> displayTextInputDialog(BuildContext context) async {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Line Name :'),
            content: DropdownButtonFormField(
                value: dropdownvalue,
                hint: Text('โปรดเลือก Line ตรงนี้'),
                icon: Icon(Icons.search),
                items: item2.map((String items) {
                  return DropdownMenuItem(
                    value: items,
                    child: Text(
                      items,
                      style: textStyle4(12),
                    ),
                  );
                }).toList(),
                onChanged: (String? value1) {
                  dropdownvalue = value1!;
                  setState(() {
                    valueText = value1.toString();
                    dropdownvalue;
                  });
                }),
            // content: TextField(
            //   onChanged: (value) {
            //     setState(() {
            //       valueText = value;
            //     });
            //   },
            //   controller: textFieldController,
            //   decoration: const InputDecoration(hintText: "key part No."),
            // ),

            actions: <Widget>[
              MaterialButton(
                color: Colors.red,
                textColor: Colors.white,
                child: const Text('CANCEL'),
                onPressed: () {
                  setState(() {
                    Navigator.pop(context);
                  });
                },
              ),
              MaterialButton(
                color: Colors.green,
                textColor: Colors.white,
                child: const Text('OK'),
                onPressed: () {
                  setState(() {
                    partNo = valueText;
                    Navigator.pop(context);
                  });
                },
              ),
            ],
          );
        });
  }

/////////////////////////////////////////////////function////////////////////////////////////////////////////////////////////////////
  //Step 1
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
