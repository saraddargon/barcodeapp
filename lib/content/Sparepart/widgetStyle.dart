import 'package:flutter/material.dart';

TextStyle textStyle1() {
  return const TextStyle(
    fontSize: 13,
    fontStyle: FontStyle.normal,
  );
}

TextStyle textStyle2() {
  return const TextStyle(
    fontSize: 13,
    fontStyle: FontStyle.normal,
    color: Color.fromARGB(255, 0, 65, 117),
  );
}

TextStyle textStyle3() {
  return const TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.bold,
    color: Color.fromARGB(255, 0, 65, 117),
  );
}

TextStyle textStyle4(double size) {
  return TextStyle(
    fontSize: size,
    fontWeight: FontWeight.normal,
  );
}

TextStyle textStyle5(double size, Color? col) {
  return TextStyle(
    fontSize: size,
    fontWeight: FontWeight.bold,
    color: col,
  );
}

TextStyle textStyle6(double size, Color? col) {
  return TextStyle(
    fontSize: size,
    fontWeight: FontWeight.normal,
    color: col,
  );
}

TextStyle textStyleCon(double size, String con) {
  Color? condi = Colors.red;
  if (con == "Waiting") {
    condi = Colors.red;
  }
  if (con == "Completed") {
    condi = Colors.green;
  }
  if (con == "Partial") {
    condi = Colors.orange;
  }

  return TextStyle(
    fontSize: size,
    fontWeight: FontWeight.bold,
    color: condi,
  );
}

BoxDecoration myBoxDecoration(int index) {
  return BoxDecoration(
    color: (index % 2) == 1
        ? Colors.white
        : const Color.fromARGB(255, 252, 250, 228),
    border: Border(
      bottom: BorderSide(color: Colors.lightBlue.shade100),
    ),
  );
}

BoxDecoration myBoxDecoration2(int index) {
  return BoxDecoration(
    color: (index % 2) == 1
        ? Colors.white
        : const Color.fromARGB(255, 227, 242, 253),
    border: Border(
      bottom: BorderSide(color: Colors.lightBlue.shade100),
    ),
  );
}

BoxDecoration myBoxDecoration3(int index) {
  return BoxDecoration(
    color: (index % 2) == 1 ? Colors.white : Colors.white,
    border: Border(
      bottom: BorderSide(color: Colors.lightBlue.shade100),
    ),
  );
}

Text MyText(String text, double size, Color col) {
  return Text(
    text,
    style: textStyle6(size, col),
  );
}

Text MyText2(String text, double size, Color col) {
  return Text(
    text,
    style: textStyle5(size, col),
  );
}
