import 'package:flutter/material.dart';

Future<void> showMessage(BuildContext context, String showHeader,
    String showValue, Color? hdColor, Color? ldColor) async {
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
            },
          ),
          // TextButton(
          //   child: const Text('Cancel'),
          //   onPressed: () {
          //     Navigator.of(context).pop();
          //   },
          // ),
        ],
      );
    },
  );
}

void sneckBar(
    BuildContext context, String value, Color showColor, int showSec) {
  var snackBar = SnackBar(
      content: Text(value),
      backgroundColor: showColor,
      duration: Duration(seconds: showSec));

  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}

Future<void> showMessageCondition(
    BuildContext context,
    String showHeader,
    String showValue,
    Color? hdColor,
    Color? ldColor,
    int ac,
    String ty,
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
