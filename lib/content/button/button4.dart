import 'package:barcodeapp/content/Sparepart/woCheckStatus.dart';
import 'package:barcodeapp/global.dart';
import 'package:flutter/material.dart';

class Button4 extends StatefulWidget {
  const Button4({Key? key}) : super(key: key);

  @override
  State<Button4> createState() => _Button4State();
}

class _Button4State extends State<Button4> {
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
                builder: (context) => WOStatus(),
              ));
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const <Widget>[
            Text(
              '  4. Status WO',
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
