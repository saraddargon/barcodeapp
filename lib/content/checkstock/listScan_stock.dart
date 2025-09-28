// ignore_for_file: file_name
import 'package:barcodeapp/content/checkstock/utils.dart';
import 'package:flutter/material.dart';
import '../../Classdb/ClassTag.dart';

DataTable listData(List<ListTAG> entries) {
  final List<String> columns = [
    'Zone No.',
    'Part No.',
    'Quantity',
    'Lot No.',
    'id'
  ];
  return DataTable(columns: getColumns(columns), rows: getRows(entries));
}

List<DataColumn> getColumns(List<String> columns) {
  return columns.map((String column) {
    return DataColumn(label: Text(column));
  }).toList();
}

List<DataRow> getRows(List<ListTAG> tags) => tags.map((ListTAG tag) {
      final cells = [tag.pZone, tag.pPartNo, tag.pQty, tag.pLot, tag.pid];

      return DataRow(
        cells: Utils.modelBuilder(cells, (index, cell) {
          final showEditIcon = index == 0 || index == 1;

          return DataCell(
            Text('$cell'),
            showEditIcon: false,
            onTap: () {
              // switch (index) {
              //   case 0:
              //     editFirstName(user);
              //     break;
              //   case 1:
              //     editLastName(user);
              //     break;
              // }
            },
          );
        }),
      );
    }).toList();

ListView loadData2(List<ListTAG> entries) {
  return ListView.builder(
      padding: const EdgeInsets.all(1),
      itemCount: entries.length,
      itemBuilder: (BuildContext context, int index) {
        return Container(
          height: 50,
          color: Colors.white, //Colors.amber[colorCodes[index]],
          child:
              Center(child: Text('Entry ${entries[index].pPartNo.toString()}')),
        );
      });
}
