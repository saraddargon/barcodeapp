import 'package:barcodeapp/Classdb/ClassTag.dart';

int check(List<WOList> listwo2) {
  int rt = 0;
  for (var element in listwo2) {
    if (element.checkStatus == "Completed") {
      rt += 1;
    }
  }
  return rt;
}

int checklistBom(List<ListBOM> listwo2) {
  int rt = 0;
  for (var element in listwo2) {
    if (element.status == "Completed") {
      rt += 1;
    }
  }
  return rt;
}

List<ListBOM> checklistBomCutStatus(List<ListBOM> listwo2) {
  // int rt = 0;
  // for (var element in listwo2) {
  //   if (element.status == "Completed") {
  //     rt += 1;
  //   }
  // }
  listwo2.removeWhere((element) => element.status == 'Completed');
  // listwo2.removeWhere((element) => element.status == 'Waiting');
  return listwo2;
}

List<ListBOM> checklistBomSetSort(List<ListBOM> listwo2) {
  int seq = 0;
  List<ListBOM> listBom1 = <ListBOM>[];
  for (var element in listwo2) {
    if (element.scanQty! > 0) {
      seq += 1;
      element.lno = seq;
      element.status = 'Partial';
      listBom1.add(element);
    }
  }
  for (var element in listwo2) {
    if (element.scanQty! <= 0) {
      seq += 1;
      element.lno = seq;
      listBom1.add(element);
    }
  }

  return listBom1;
}
