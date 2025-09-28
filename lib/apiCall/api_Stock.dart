import 'package:barcodeapp/global.dart';
import 'package:http/http.dart' as http;
import 'dart:async';
import 'dart:convert';

Future<String> getTagApi(int id) async {
  String err = "";
  DBData dbs = DBData();
  String pTag = "";

  var body = jsonEncode({
    'ID': id,
  });

  if (true) {
    // ignore: prefer_interpolation_to_compose_strings
    final jobsListAPIUrl = dbs.url + 'Stock/CheckID';

    final response = await http.post(
      Uri.parse(jobsListAPIUrl),
      headers: {"Content-Type": "application/json"},
      body: body,
    );
    if (response.statusCode == 200) {
      Map<String, dynamic> data = jsonDecode(response.body);
      err = data['pStatus'];
      pTag = data['pTag'];
      dbs.assetCode = data['pTag2'];
      if (err != "") {}
    } else {}
  }
  return pTag;
}

Future<String> deleteTagApi(int id) async {
  String err = "";
  DBData dbs = DBData();
  String pTag = "";

  var body = jsonEncode({'pCheckNo': '$dbs.CheckNo', 'pId': id, 'pStatus': ''});

  if (true) {
    // ignore: prefer_interpolation_to_compose_strings
    final jobsListAPIUrl = dbs.url + 'Stock/DeleteTag';

    final response = await http.post(
      Uri.parse(jobsListAPIUrl),
      headers: {"Content-Type": "application/json"},
      body: body,
    );
    if (response.statusCode == 200) {
      Map<String, dynamic> data = jsonDecode(response.body);
      pTag = data['pStatus'];
    } else {}
  }
  return pTag;
}

Future<String> saveTag(var body) async {
  String value = "";
  DBData dbs = DBData();
  if (true) {
    final jobsListAPIUrl = dbs.url + 'Stock/AddTag';

    final response = await http.post(
      Uri.parse(jobsListAPIUrl),
      headers: {"Content-Type": "application/json"},
      body: body,
    );
    if (response.statusCode == 200) {
      Map<String, dynamic> data = jsonDecode(response.body);
      value = data['pStatus'];
      if (value == "") {
        value = "OK";
      }
    } else {}
  }
  return value;
}
