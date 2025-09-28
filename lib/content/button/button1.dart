import 'package:barcodeapp/content/Sparepart/supplyStatus1.dart';
import 'package:barcodeapp/global.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Button1 extends StatefulWidget {
  const Button1({Key? key}) : super(key: key);

  @override
  State<Button1> createState() => _Button1State();
}

class _Button1State extends State<Button1> {
  DBData db = DBData();
  final ButtonStyle style = ElevatedButton.styleFrom(
    textStyle: const TextStyle(fontSize: 20),
    elevation: 5.0,
    //foregroundColor: Colors.white,
    padding: const EdgeInsets.all(20),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
    ),
  );
  void getrequest() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString("dDate", DateTime.now().toString().substring(0, 10));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      width: double.infinity,
      // height: 80,
      // ignore: deprecated_member_use
      child: ElevatedButton(
        //elevation: 5,
        style: ElevatedButton.styleFrom(
          textStyle: const TextStyle(fontSize: 20),
          elevation: 5.0,
          backgroundColor: const Color.fromARGB(255, 1, 51, 80),
          padding: const EdgeInsets.all(20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        onPressed: () {
          db.selectchioce = 1;
          Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SupplyStatus1(),
              )).then((val) => val ? getrequest() : null);

          //   Navigator.push(
          //       context,
          //       MaterialPageRoute(
          //         builder: (context) => SupplyStatus1(),
          //       ));
        },

        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const <Widget>[
            Text(
              '  1. Supply Status',
              style: TextStyle(
                color: Color.fromARGB(255, 255, 255, 255),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
