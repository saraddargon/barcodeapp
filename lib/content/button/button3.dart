import 'package:barcodeapp/content/checkstock/checkstock1.dart';
import 'package:barcodeapp/content/expacking/PackingShippingH1.dart';
import 'package:barcodeapp/global.dart';
import 'package:flutter/material.dart';

class Button3 extends StatefulWidget {
  const Button3({Key? key}) : super(key: key);

  @override
  State<Button3> createState() => _Button3State();
}

class _Button3State extends State<Button3> {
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
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      width: double.infinity,
      // height: 80,
      // ignore: deprecated_member_use
      child: ElevatedButton(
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
          db.selectchioce = 2;
          Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CheckStock1(),
              ));
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const <Widget>[
            Text(
              '  3. Check Stock',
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
