// ignore_for_file: prefer_interpolation_to_compose_strings, prefer_const_constructors, unnecessary_string_interpolations, use_build_context_synchronously
import 'dart:async';
import 'dart:convert';
import 'package:barcodeapp/apiCall/api_Stock.dart';
import 'package:barcodeapp/content/checkstock/dialog_show.dart';
import 'package:barcodeapp/global.dart';
import 'package:barcodeapp/model/sqlmanament.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../Classdb/ClassTag.dart';

// ignore: must_be_immutable
class CheckStock3 extends StatefulWidget {
  String tobj = "";
  String loc = "";
  String tag = "";
  int idTag = 0;

  //Packing({Key? key, required this.tobj}) : super(key: key);
  CheckStock3({
    Key? key,
    required this.tobj,
    required this.loc,
    required this.tag,
    required this.idTag,
  }) : super(key: key);

  @override
  CheckStock3State createState() => CheckStock3State();
}

class CheckStock3State extends State<CheckStock3> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  Sqlmanagement sqm = Sqlmanagement();
  DBData dbs = DBData();
  bool statusErr = false;

  String checkNo = "";
  String location = "";
  String scanTAG = "";
  String scanTag2 = "";
  String sStatus = "";
  String deviceImei = "";
  bool showKeyBoard = false;
  int selectedIndex = 0;
  int uQty = 0;
  int iQty = 0;
  String partNo = "";
  String lotNo = "";
  String ofTag = "";
  int snp = 0;
  int idTagx = 0;

  List<GetTag> gDataTag = <GetTag>[];
  FocusNode myFocusNode = FocusNode();
  ///////////////Valiable///////////////////////

  @override
  initState() {
    super.initState();
    //dbs.checkNo = widget.tobj.toUpperCase();
    checkNo = widget.tobj.toUpperCase();
    location = widget.loc.toUpperCase();
    scanTAG = widget.tag.toUpperCase();
    idTagx = widget.idTag;
    scanTag2 = dbs.assetCode;

    if (checkNo != '') {
      exportPDA01(scanTAG);
      setState(() {
        scanTAG = widget.tag.toUpperCase();
        showKeyBoard = false;
        sStatus = "";
      });
    }
  }

  @override
  void dispose() {
    // Clean up the focus node when the Form is disposed.
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Check Stock Detail'),
        backgroundColor: Color.fromARGB(255, 1, 73, 133),
        automaticallyImplyLeading: false,
        actions: <Widget>[
          IconButton(
            icon: Icon(
              Icons.home,
              color: Colors.green.shade300,
            ),
            onPressed: () {
              if (checkNo != '') {
                // showSneckBarCallmessage('BACK', Colors.green, 1);
                // exportPDA01(scanTAG);
                Navigator.pop(context, true);
              }
            },
          ),
          SizedBox(
            width: 20,
          ),
          IconButton(
            icon: Icon(
              Icons.refresh,
              color: Colors.green.shade300,
            ),
            onPressed: () {
              if (checkNo != '') {
                showSneckBarCallmessage('Refresh Completed.', Colors.green, 1);
                exportPDA01(scanTAG);
              }
            },
          ),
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
            Text('   TAG :  '),
            Text(
              scanTAG,
              style: TextStyle(fontSize: 9),
            ),
          ]),
          SizedBox(height: 2),
          Text(
            'ID:' + idTagx.toString(),
            style: TextStyle(
              fontSize: 11,
            ),
          ),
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
                      controller: TextEditingController(text: snp.toString()),
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                      ),
                      decoration: InputDecoration(
                          labelText: 'SNP',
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
                      controller: TextEditingController(text: ofTag.toString()),
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                      ),
                      decoration: InputDecoration(
                          labelText: 'Of TAG',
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
                      readOnly: false,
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
                            borderSide:
                                BorderSide(width: 2, color: Colors.blue),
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
                          uQty = int.parse(value);
                        });
                      },
                      controller: TextEditingController(text: uQty.toString()),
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
        ],
      ),
      extendBody: true,
      bottomNavigationBar: SizedBox(
        height: 47,
        child: BottomNavigationBar(
          backgroundColor: Color.fromARGB(255, 1, 73, 133),
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.save),
              label: 'Save Data',
            ),
            // BottomNavigationBarItem(
            //   icon: Icon(
            //     Icons.qr_code_scanner,
            //     size: 20,
            //   ),
            //   label: 'Delete',
            //   backgroundColor: Colors.orangeAccent,
            // ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.delete,
                color: Color.fromARGB(255, 255, 121, 121),
              ),
              label: 'Delete Data',
            ),
          ],
          selectedLabelStyle: TextStyle(fontSize: 10),
          unselectedLabelStyle: TextStyle(fontSize: 10),
          unselectedItemColor: Colors.white,
          currentIndex: selectedIndex,
          selectedItemColor: Colors.orange[200],
          onTap: _onItemTapped,
        ),
      ),
    );
  }

/////////////////////////////////Function//////////////////////////////////

  void _onItemTapped(int index) async {
    selectedIndex = index;
    setState(() {
      selectedIndex = index;
    });

    if (index == 1) {
      //Delete//
      sStatus = "";
      await showMessageCondition(context, "Do you want Delete?",
          "Delete Part :" + partNo, Colors.red, Colors.orange, 1, "", idTagx);

      if (sStatus == "OK") {
        //closePage();
      }
    } else if (index == 2) {
      // print('2');
    } else if (index == 0) {
      //Save//
      sStatus = "";
      SaveData();
    }
  }

  Future<void> SaveData() async {
    String value = "";
    String user = dbs.users;
    String uTag = scanTAG;
    if (idTagx != 0) {
      uTag = scanTag2;
    }
    var body = jsonEncode({
      'pTag': '$uTag',
      'pCheckNo': '$checkNo',
      'pLocation': '$location',
      'pQty': uQty,
      'pLotNo': '$lotNo',
      'pStatus': '',
      'pUser': '$user',
      'pEmi': '$user',
      'pid': idTagx
    });
    // print(body);
    // if (idTagx != 0) {
    //   showSneckBarCallmessage('TAG Duplicate!!!!', Colors.red, 2);
    // } else {
    //   value = await saveTag(body);
    // }
    value = await saveTag(body);
    if (value == "OK") {
      showSneckBarCallmessage('Insert Completed.', Colors.green, 2);
      closePage();
    } else {
      showSneckBarCallmessage(value, Colors.red, 2);
    }
  }

  Future<String> clearData() async {
    setState(() {
      statusErr = false;
      sStatus = "";
      scanTAG = "";
    });
    return "";
  }

  Future<void> exportPDA01(String value) async {
    if (checkNo != '') {
      gDataTag.clear();
      // print('Check 3 ->>>>' + value);
      var body =
          jsonEncode({'pTag': '$value', 'pCheckNo': '$checkNo', 'pStatus': ''});

      if (true) {
        final jobsListAPIUrl = dbs.url + 'Stock/GetStock';

        final response = await http.post(
          Uri.parse(jobsListAPIUrl),
          headers: {"Content-Type": "application/json"},
          body: body,
        );
        if (response.statusCode == 200) {
          uQty = 0;
          iQty = 0;
          Map<String, dynamic> data = jsonDecode(response.body);
          setState(() {
            uQty = data['pQty']; // rd.pQty!;
            partNo = data['pPartNo']; //rd.pPartNo!;
            lotNo = data['pLot']; //rd.pLot!;
            ofTag = data['pOfTag']; //rd.pOfTag!;
            snp = data['pSNP']; //rd.pSNP!;
          });
          showSneckBarCallmessage('Load Tag Completed!', Colors.green, 1);
        } else {
          setState(() {
            statusErr = true;
            sStatus = "Error Load TAG!!";
            showSneckBarCallmessage('Error Load TAG!!', Colors.red, 3);
          });
        }
      }
    }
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
                //Navigator.of(context).pop();
                //Navigator.pop(context, true);
                //Call Function//
                //Add TAG//
                value = await deleteTagApi(id);
                if (value == "OK") {
                  setState(() {
                    sStatus = "OK";
                  });
                  showSneckBarCallmessage('Delete Completed.', Colors.green, 2);
                  Navigator.of(context).pop();
                } else {
                  Navigator.of(context).pop();
                  showSneckBarCallmessage('Can not Delete!!.', Colors.red, 2);
                }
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

  void closePage() {
    Navigator.pop(context, true);
  }
}

/////////////////////////////////////View////////////////////////////////
