// ignore_for_file: prefer_interpolation_to_compose_strings, prefer_const_constructors, unnecessary_string_interpolations
import 'package:barcodeapp/global.dart';
import '../model/CheckStockModel.dart';
import 'package:http/http.dart' as http;
import 'dart:async';
import 'dart:convert';

class Stockdb {
  Future<bool> _CheckStockNo(String _value) async {
    bool RT = false;
    if (_value != '') {
      DBData dbs = DBData();
      String apiUrl = dbs.url + 'Stock/GetNo';
      if (true) {
        // print(jobsListAPIUrl);
        //final response = await http.get(Uri.parse(jobsListAPIUrl));
        var body = jsonEncode(
            {'pCheckNo': '$_value', 'pStatus': '', 'pRemark': '', 'pid': 0});

        final response = await http.post(
          Uri.parse(apiUrl),
          headers: {"Content-Type": "application/json"},
          body: body,
        );

        if (response.statusCode == 200) {
          List jsonResponse = json.decode(response.body);
          List<CheckStock_M1> jsb = jsonResponse
              .map((job) => new CheckStock_M1.fromJson(job))
              .toList();
          jsb.forEach((element) {
            if (element.pStatus == "OK") {
              RT = true;
            }
          });
        }
      }
    }
    return RT;
  }
}
