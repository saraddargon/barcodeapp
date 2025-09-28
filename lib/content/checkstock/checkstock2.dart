// ignore_for_file: prefer_interpolation_to_compose_strings, prefer_const_constructors, unnecessary_string_interpolations
import 'dart:async';
import 'dart:convert';
import 'package:barcodeapp/apiCall/api_Stock.dart';
import 'package:barcodeapp/content/checkstock/checkstock3.dart';
import 'package:barcodeapp/content/checkstock/dialog_show.dart';
import 'package:barcodeapp/global.dart';
import 'package:barcodeapp/model/sqlmanament.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:input_with_keyboard_control/input_with_keyboard_control.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../Classdb/ClassTag.dart';

// ignore: must_be_immutable
class CheckStock2 extends StatefulWidget {
  String tobj = "";
  String loc = "";

  //Packing({Key? key, required this.tobj}) : super(key: key);
  CheckStock2({
    Key? key,
    required this.tobj,
    required this.loc,
  }) : super(key: key);

  @override
  CheckStock2State createState() => CheckStock2State();
}

class CheckStock2State extends State<CheckStock2> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  Sqlmanagement sqm = Sqlmanagement();
  DBData dbs = DBData();
  bool statusErr = false;

  String checkNo = "";
  String location = "";
  String scanTAG = "";
  String sStatus = "";
  String deviceImei = "";
  bool showKeyBoard = false;
  int selectedIndex = 0;
  int uQty = 0;
  int iQty = 0;
  int idTag = 0;
  List<ListTAG> exviewS1 = <ListTAG>[];
  FocusNode myFocusNode = FocusNode();
  InputWithKeyboardControlFocusNode scanNode =
      InputWithKeyboardControlFocusNode();
  getRequests() async {
    //print('sompong page2');
    exportPDA01(checkNo);
    setState(() {
      scanTAG = "";
      scanNode.requestFocus();
    });
  }

  @override
  initState() {
    super.initState();

    checkNo = widget.tobj.toUpperCase();
    location = widget.loc.toUpperCase();

    if (checkNo != '') {
      exportPDA01(dbs.checkNo);
      setState(() {
        showKeyBoard = false;
        sStatus = "";
        scanTAG = "";
      });
    }
  }

  void setdefault() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    // prefs.setString('Location', value);
  }

  @override
  void dispose() {
    // Clean up the focus node when the Form is disposed.
    scanNode.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Check Stock Scan'),
        backgroundColor: Color.fromARGB(255, 1, 73, 133),
        actions: <Widget>[
          IconButton(
            icon: Icon(
              Icons.refresh,
              color: Colors.green.shade200,
            ),
            onPressed: () {
              if (checkNo != '') {
                // print('sss');
                setState(() {
                  statusErr = false;
                  scanTAG = "";
                });
                showSneckBarCallmessage(
                    'Refresh Completed.', Colors.lightBlue, 1);
                exportPDA01(checkNo);
                scanNode.requestFocus();
                // print('sss');
              }
            },
          )
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(height: 10),
          Row(
            children: [
              Text('   Check No. : '),
              Text(
                checkNo,
                style: TextStyle(color: Colors.blue.shade900),
              ),
              Text('     Location :  '),
              Text(
                location,
                style: TextStyle(
                  color: Colors.blue,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 5),
          Row(children: <Widget>[
            Text('   Scan QR :  '),
            InputWithKeyboardControl(
              focusNode: scanNode,
              onSubmitted: (value) {
                setState(() {
                  scanTAG = value;
                  idTag = 0;
                  addTag(value);
                });
              },
              autofocus: true,
              controller: TextEditingController(text: scanTAG),
              width: 200,
              startShowKeyboard: showKeyBoard,
              buttonColorEnabled: Colors.blue,
              buttonColorDisabled: Colors.black,
              underlineColor: Color.fromARGB(255, 0, 21, 39),
              showUnderline: true,
              showButton: true,
            ),
          ]),
          SizedBox(height: 5),
          Expanded(
            child: SingleChildScrollView(
                child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(5),
              child: Column(
                children: <Widget>[
                  Visibility(
                    visible: false,
                    child: Text(
                      sStatus,
                      style: TextStyle(
                        color: Colors.red,
                      ),
                    ),
                  ),
                  jobsListView(exviewS1),
                ],
              ),
            )),
          ),
        ],
      ),
      // extendBody: true,
      // bottomNavigationBar: SizedBox(
      //   height: 47,
      //   child: BottomNavigationBar(
      //     backgroundColor: Color.fromARGB(255, 1, 73, 133),
      //     items: const <BottomNavigationBarItem>[
      //       BottomNavigationBarItem(
      //         icon: Icon(Icons.home),
      //         label: 'Back',
      //       ),
      //       BottomNavigationBarItem(
      //         icon: Icon(
      //           Icons.qr_code_scanner,
      //           size: 20,
      //         ),
      //         label: 'New Scan',
      //         backgroundColor: Colors.orangeAccent,
      //       ),
      //       BottomNavigationBarItem(
      //         icon: Icon(Icons.refresh),
      //         label: 'Refresh',
      //       ),
      //     ],
      //     selectedLabelStyle: TextStyle(fontSize: 10),
      //     unselectedLabelStyle: TextStyle(fontSize: 10),
      //     unselectedItemColor: Colors.white,
      //     currentIndex: selectedIndex,
      //     selectedItemColor: Colors.orange[200],
      //     onTap: _onItemTapped,
      //   ),
      // ),
    );
  }

/////////////////////////////////Function//////////////////////////////////
  SizedBox jobsListView(List<ListTAG> data) {
    return SizedBox(
      height: 460,
      child: DataTable2(
          headingRowColor:
              MaterialStateColor.resolveWith((states) => Colors.black),
          columnSpacing: 12,
          horizontalMargin: 20,
          minWidth: 530,
          dataRowHeight: 30.0,
          headingRowHeight: 24,
          dataTextStyle: const TextStyle(color: Colors.black87),
          columns: const [
            DataColumn2(
              label: Text(
                'Zone',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
              size: ColumnSize.S,
            ),
            DataColumn2(
              label: Text(
                'Part No.',
                style: TextStyle(color: Colors.white),
              ),
              size: ColumnSize.L,
            ),
            DataColumn2(
              label: Text(
                'Qty',
                style: TextStyle(color: Colors.white),
              ),
              size: ColumnSize.S,
              numeric: true,
            ),
            DataColumn2(
              label: Text(
                'Lot No.',
                style: TextStyle(color: Colors.white),
              ),
              size: ColumnSize.S,
            ),
            DataColumn2(
              label: Text(
                'OfTag',
                style: TextStyle(color: Colors.white),
              ),
              size: ColumnSize.S,
            ),
            DataColumn2(
              label: Text(
                'Edit',
                style: TextStyle(color: Colors.white),
              ),
              numeric: true,
              size: ColumnSize.S,
            ),
          ],
          rows: List<DataRow>.generate(
            data.length,
            (index) => DataRow(cells: [
              DataCell(Text(data[index].pZone.toString())),
              DataCell(Text(data[index].pPartNo.toString())),
              DataCell(Text(data[index].pQty.toString())),
              DataCell(Text(data[index].pLot.toString())),
              DataCell(Text(data[index].pOfTag.toString())),
              DataCell(SizedBox(
                height: 24,
                width: 40,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.blue,
                  ),
                  onPressed: () {
                    // showMyDialogDelete(data[index].pid.toString());
                    showMessageCondition(
                        context,
                        'Do you want Update?',
                        'Part No. ' + data[index].pPartNo.toString(),
                        Colors.black,
                        Colors.blue,
                        1,
                        'Stock',
                        data[index].pid);
                  },
                  child: const Icon(
                    Icons.edit,
                    size: 14,
                  ),
                ),
              ))
            ]),
          )),
    );
  }

  void _onItemTapped(int index) {
    selectedIndex = index;
    setState(() {
      selectedIndex = index;
    });

    if (index == 1) {
      exportPDA01(checkNo);
      statusErr = false;
      scanTAG = "";
      scanNode.requestFocus();
    } else if (index == 2) {
      exportPDA01(checkNo);
      statusErr = false;
      scanTAG = "";
      scanNode.requestFocus();

      //
    } else if (index == 0) {
      //  createJobPost();
      Navigator.of(context).pop();
      // _showMyDialogSave("");
    }
  }

  Future<String> clearData() async {
    setState(() {
      // barcode = "";
      statusErr = false;
      sStatus = "";
      scanTAG = "";

      //scanNode.requestFocus();
    });
    return "";
  }

  Future<void> exportPDA01(String value) async {
    if (checkNo != '') {
      exviewS1.clear();
      deviceImei = dbs.users;
      var body = jsonEncode(
          {'pEmi': '$deviceImei', 'pCheckNo': '$checkNo', 'pLoc': '$location'});

      if (true) {
        final jobsListAPIUrl = dbs.url + 'Stock/ListcheckStock2';

        final response = await http.post(
          Uri.parse(jobsListAPIUrl),
          headers: {"Content-Type": "application/json"},
          body: body,
        );
        if (response.statusCode == 200) {
          //  print('api ok=' + body);
          List jsonResponse = json.decode(response.body);
          uQty = 0;
          iQty = 0;
          setState(() {
            exviewS1 =
                jsonResponse.map((job) => ListTAG.fromJson(job)).toList();
          });

          for (var rd in exviewS1) {
            uQty = rd.pid;
            iQty += 1;
          }
        } else {
          setState(() {
            statusErr = true;
            sStatus = "Error Load TAG!!";
          });
        }
      }
    }
  }

  Future<void> addTag(String value) async {
    String err = "";
    if (checkNo != '') {
      exviewS1.clear();
      deviceImei = dbs.users;
      var body = jsonEncode({
        'pTag': '$value',
        'pCheckNo': '$checkNo',
        'pLocation': '$location',
        'pQty': 0,
        'pLotNo': '',
        'pStatus': '',
        'pUser': '$dbs.User',
        'pEmi': '$deviceImei'
      });

      if (true) {
        final jobsListAPIUrl = dbs.url + 'Stock/CheckTag2';

        final response = await http.post(
          Uri.parse(jobsListAPIUrl),
          headers: {"Content-Type": "application/json"},
          body: body,
        );
        if (response.statusCode == 200) {
          Map<String, dynamic> data = jsonDecode(response.body);
          err = data['pStatus'];

          statusErr = false;
          if (err != "") {
            statusErr = true;
            setState(() {
              statusErr = true;
              sStatus = err;
            });
          }
        } else {
          setState(() {
            statusErr = true;
            sStatus = 'err:api connection';
          });
        }
        if (statusErr) {
          showCallmessage('Insert Invalid!', err, Colors.red, Colors.pink);
          callStatus();
        } else {
          nextPage(value);
        }
      }
    }
  }

  void callStatus() {
    exportPDA01(checkNo);
    setState(() {
      scanTAG = '';
      showKeyBoard = false;
      scanNode.requestFocus();
    });
  }

  void nextPage(String value) {
    Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CheckStock3(
            tobj: checkNo,
            loc: location,
            tag: value,
            idTag: idTag,
          ),
        )).then((val) => val ? getRequests() : null);
  }

//////////////////////////////////SHOW MESSAGE///////////////////////////
  void showCallmessage(
      String hText, String lText, Color? coHeader, Color? coLine) {
    showMessage(context, hText, lText, coHeader, coLine);
  }

  void showSneckBarCallmessage(String hText, Color coHeader, int showSec) {
    sneckBar(context, hText, coHeader, showSec);
  }

  Future<void> showMessageCondition(
      BuildContext context,
      String showHeader,
      String showValue,
      Color? hdColor,
      Color? ldColor,
      int ac,
      String value,
      int id) async {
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
                //Call Function//
                //Add TAG//
                dbs.assetCode = "";
                value = await getTagApi(id);
                setState(() {
                  idTag = id;
                });
                // print(value);
                nextPage(value);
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



/////////////////////////////////////View////////////////////////////////

