import 'package:barcodeapp/Classdb/ClassTag.dart';
import 'package:barcodeapp/global.dart';
import 'package:http/http.dart' as http;
import 'dart:async';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

Future<String> apiCheckWO(var body) async {
  String rt = "";
  DBData dbs = DBData();
  if (true) {
    // ignore: prefer_interpolation_to_compose_strings
    final jobsListAPIUrl = dbs.url + 'pda/CheckWO';
    final response = await http.post(
      Uri.parse(jobsListAPIUrl),
      headers: {"Content-Type": "application/json"},
      body: body,
    );
    if (response.statusCode == 200) {
      Map<String, dynamic> data = jsonDecode(response.body);
      rt = data['pStatus'];
    } else {}
  }
  return rt;
}

Future<void> apiLoadWO(String wo) async {
  DBData dbs = DBData();
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  prefs.setDouble('pQty', 0);
  prefs.setString('pWO', '');
  prefs.setString('pLot', '');
  prefs.setString('pPart', '');
  prefs.setString('pDesc', '');
  prefs.setString('pLine', '');
  prefs.setString('pStatusWO', '');
  prefs.setInt('pSNP', 0);
  prefs.setString('pRemarkH', '');

  var body = jsonEncode({'pWONo': '$wo', 'pStatus': ''});
  final jobsListAPIUrl = dbs.url + 'pda/GetWO';
  final response = await http.post(
    Uri.parse(jobsListAPIUrl),
    headers: {"Content-Type": "application/json"},
    body: body,
  );

  if (response.statusCode == 200) {
    Map<String, dynamic> data = jsonDecode(response.body);
    // rt = data['pStatus'];
    prefs.setDouble('pQty', data['Qty']);
    prefs.setString('pWO', data['pWONo']);
    prefs.setString('pLot', data['pLotNo']);
    prefs.setString('pPart', data['pPartFG']);
    prefs.setString('pDesc', data['pDesc']);
    prefs.setString('pLine', data['pLine']);
    prefs.setString('pStatusWO', data['pStatus']);
    prefs.setInt('pSNP', data['pSNP']);
    prefs.setString('pRemarkH', data['pRemarkH']);
  } else {}
}

Future<List<ListBOM>> apiLoadBOM(String wo) async {
  List<ListBOM> listBom = <ListBOM>[];
  DBData dbs = DBData();
  var body = jsonEncode({'pWONo': '$wo', 'pStatus': ''});
  //print(body);
  if (true) {
    // ignore: prefer_interpolation_to_compose_strings
    final jobsListAPIUrl = dbs.url + 'pda/ListBom';
    final response = await http.post(
      Uri.parse(jobsListAPIUrl),
      headers: {"Content-Type": "application/json"},
      body: body,
    );
    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      listBom = jsonResponse.map((job) => ListBOM.fromJson(job)).toList();
      //print(response.body);
    } else {}
  }

  return listBom;
}

Future<List<ListBOM>> apiLoadBOMPart(String wo, String part) async {
  List<ListBOM> listBom = <ListBOM>[];
  DBData dbs = DBData();
  var body = jsonEncode({'pWONo': '$wo', 'pStatus': '$part'});

  if (true) {
    // ignore: prefer_interpolation_to_compose_strings
    final jobsListAPIUrl = dbs.url + 'pda/ListBomPart';
    final response = await http.post(
      Uri.parse(jobsListAPIUrl),
      headers: {"Content-Type": "application/json"},
      body: body,
    );
    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      listBom = jsonResponse.map((job) => ListBOM.fromJson(job)).toList();
      // print(response.body);
      print(listBom.length);
    } else {}
  }

  return listBom;
}

Future<List<ListBOM>> apiLoadBOMCK(String wo) async {
  List<ListBOM> listBom = <ListBOM>[];
  DBData dbs = DBData();
  var body = jsonEncode({'pWONo': '$wo', 'pStatus': ''});
  if (true) {
    // ignore: prefer_interpolation_to_compose_strings
    final jobsListAPIUrl = dbs.url + 'pda/ListBomCK';
    final response = await http.post(
      Uri.parse(jobsListAPIUrl),
      headers: {"Content-Type": "application/json"},
      body: body,
    );
    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      listBom = jsonResponse.map((job) => ListBOM.fromJson(job)).toList();
    } else {}
  }
  return listBom;
}

Future<List<WOList>> apiWOList(String dateFilter, String part) async {
  List<WOList> wolist = <WOList>[];
  DBData dbs = DBData();
  var body = jsonEncode({'pWONo': '$dateFilter', 'pStatus': '$part'});
  if (true) {
    // ignore: prefer_interpolation_to_compose_strings
    final jobsListAPIUrl = dbs.url + 'pda/ListWO';
    final response = await http.post(
      Uri.parse(jobsListAPIUrl),
      headers: {"Content-Type": "application/json"},
      body: body,
    );
    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      wolist = jsonResponse.map((job) => WOList.fromJson(job)).toList();
    } else {}
  }
  return wolist;
}

Future<List<GuideLot>> apiGuideLot(String part) async {
  List<GuideLot> guideLot = <GuideLot>[];
  DBData dbs = DBData();
  var body = jsonEncode({'pWONo': '$part', 'pStatus': ''});
  if (true) {
    // ignore: prefer_interpolation_to_compose_strings
    final jobsListAPIUrl = dbs.url + 'pda/GuideLot';
    final response = await http.post(
      Uri.parse(jobsListAPIUrl),
      headers: {"Content-Type": "application/json"},
      body: body,
    );
    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      guideLot = jsonResponse.map((job) => GuideLot.fromJson(job)).toList();
    } else {}
  }
  return guideLot;
}

Future<List<ListSparePart>> apiSparpart(String wo, String part) async {
  List<ListSparePart> spart = <ListSparePart>[];
  DBData dbs = DBData();
  var body = jsonEncode({'pWONo': '$wo', 'pStatus': '$part'});
  if (true) {
    // ignore: prefer_interpolation_to_compose_strings
    final jobsListAPIUrl = dbs.url + 'pda/CheckDetail';
    final response = await http.post(
      Uri.parse(jobsListAPIUrl),
      headers: {"Content-Type": "application/json"},
      body: body,
    );
    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      spart = jsonResponse.map((job) => ListSparePart.fromJson(job)).toList();
    } else {}
  }
  return spart;
}

Future<String> apiCheckTAG(
    String wo, String part, String tag, double qty) async {
  String rt = "";
  DBData dbs = DBData();
  String user1 = dbs.users;

  var body = jsonEncode({
    'pWONo': '$wo',
    'pPartRM': '$part',
    'pTag': '$tag',
    'pQty': qty,
    'pStatus': '',
    'pUser': '$user1'
  });
  if (true) {
    // ignore: prefer_interpolation_to_compose_strings
    final jobsListAPIUrl = dbs.url + 'pda/AddTAG';
    final response = await http.post(
      Uri.parse(jobsListAPIUrl),
      headers: {"Content-Type": "application/json"},
      body: body,
    );
    if (response.statusCode == 200) {
      Map<String, dynamic> data = jsonDecode(response.body);
      rt = data['pStatus'];
    } else {}
  }
  return rt;
}

Future<String> apiUpdateTag(String wo, int id, String tag, double qty) async {
  String rt = "";
  DBData dbs = DBData();
  String user1 = dbs.users;

  var body = jsonEncode({
    'pWONo': '$wo',
    'pid': id,
    'pQty': qty,
    'pStatus': '',
    'pUser': '$user1'
  });
  if (true) {
    // ignore: prefer_interpolation_to_compose_strings
    final jobsListAPIUrl = dbs.url + 'pda/UpdateTag';
    final response = await http.post(
      Uri.parse(jobsListAPIUrl),
      headers: {"Content-Type": "application/json"},
      body: body,
    );
    if (response.statusCode == 200) {
      Map<String, dynamic> data = jsonDecode(response.body);
      rt = data['pStatus'];
    } else {}
  }
  return rt;
}

Future<String> apiDeleteTAG(String wo, int id, String tag, double qty) async {
  String rt = "";
  DBData dbs = DBData();
  String user1 = dbs.users;

  var body = jsonEncode({
    'pWONo': '$wo',
    'pid': id,
    'pQty': qty,
    'pStatus': '',
    'pUser': '$user1'
  });
  if (true) {
    // ignore: prefer_interpolation_to_compose_strings
    final jobsListAPIUrl = dbs.url + 'pda/DeleteTag';
    final response = await http.post(
      Uri.parse(jobsListAPIUrl),
      headers: {"Content-Type": "application/json"},
      body: body,
    );
    if (response.statusCode == 200) {
      Map<String, dynamic> data = jsonDecode(response.body);
      rt = data['pStatus'];
    } else {}
  }
  return rt;
}

Future<List<WOStatusPX>> apiWOStatus(String wo) async {
  List<WOStatusPX> spart = <WOStatusPX>[];
  DBData dbs = DBData();
  var body = jsonEncode({'pWONo': '$wo', 'pStatus': ''});
  if (true) {
    // ignore: prefer_interpolation_to_compose_strings
    final jobsListAPIUrl = dbs.url + 'pda/ListWOStatus';
    final response = await http.post(
      Uri.parse(jobsListAPIUrl),
      headers: {"Content-Type": "application/json"},
      body: body,
    );
    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      spart = jsonResponse.map((job) => WOStatusPX.fromJson(job)).toList();
    } else {}
  }
  return spart;
}
