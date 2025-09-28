import 'package:barcodeapp/Classdb/ClassTag.dart';
import 'package:barcodeapp/content/Sparepart/sparepart2.dart';
import 'package:barcodeapp/content/Sparepart/supplyStatus1.dart';

import 'package:barcodeapp/content/Sparepart/widgetStyle.dart';
import 'package:barcodeapp/global.dart';
import 'package:flutter/material.dart';

getRequests() async {
  // final SupplyStatus1State sps = SupplyStatus1State();
  // sps.initState();
}

void nextPage2(BuildContext context) {
  Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SparePart2(),
      )).then((val) => val ? getRequests() : null);
}

///List BOM//
ListView getListWO(List<WOList> listwo, BuildContext context) {
  DBData dbs = DBData();
  //SparePart1 sp1 = SparePart1();
  return ListView.builder(
      primary: false,
      shrinkWrap: true,
      itemCount: listwo.length,
      itemBuilder: (context, index) => SizedBox(
            height: 70.0,
            child: InkWell(
              onDoubleTap: () async {
                dbs.checkNo = listwo[index].wONo.toString();
                nextPage2(context);
              },
              child: Container(
                  padding: const EdgeInsets.all(2),
                  // decoration:
                  //     BoxDecoration(border: Border.all(color: Colors.black)),
                  color: (index % 2) == 1
                      ? Colors.white
                      : const Color.fromARGB(255, 227, 242, 253),
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 5.0,
                      ),
                      Row(
                        children: [
                          Text(
                            ' WONo.: ',
                            style: textStyle4(11),
                          ),
                          Text(
                            listwo[index].wONo.toString(),
                            style: textStyle5(12, Colors.black),
                          ),
                          Text(
                            '      Status: ',
                            style: textStyle4(11),
                          ),
                          Text(
                            listwo[index].checkStatus.toString(),
                            style: textStyleCon(
                                12, listwo[index].checkStatus.toString()),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 5.0,
                      ),
                      Row(
                        children: [
                          Text(
                            ' Part: ',
                            style: textStyle4(11),
                          ),
                          Text(
                            listwo[index].partNo.toString(),
                            style: textStyle5(12, Colors.black),
                          ),
                          Text(
                            '  Use Qty: ',
                            style: textStyle4(11),
                          ),
                          Text(
                            listwo[index].quantity.toString(),
                            style: textStyle5(12, Colors.black),
                          ),
                          Text(
                            ' Lot No: ',
                            style: textStyle4(11),
                          ),
                          Text(
                            listwo[index].lotNo.toString(),
                            style: textStyle5(
                                12, const Color.fromARGB(255, 3, 82, 146)),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 5.0,
                      ),
                      Row(
                        children: [
                          Text(
                            ' Line Name: ',
                            style: textStyle4(11),
                          ),
                          Text(
                            ' ',
                            style: textStyle4(11),
                          ),
                          Text(
                            listwo[index].itemCat.toString(),
                            style: textStyle5(10, Colors.blue),
                          ),
                          Text(
                            '  ' + listwo[index].description.toString(),
                            style: textStyle5(10, Colors.black),
                          ),
                        ],
                      ),
                    ],
                  )),
            ),
          ));
}
