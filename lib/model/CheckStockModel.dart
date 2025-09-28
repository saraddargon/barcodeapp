// ignore: camel_case_types
class CheckStock_M1 {
  final String pCheckNo;
  final String pStatus;
  final String pRemark;
  final int pid;

  CheckStock_M1({
    required this.pCheckNo,
    required this.pStatus,
    required this.pRemark,
    required this.pid,
  });
  factory CheckStock_M1.fromJson(dynamic json) {
    return CheckStock_M1(
      pCheckNo: json['pCheckNo'],
      pStatus: json['pStatus'],
      pRemark: json['pRemark'],
      pid: json['pid'],
    );
  }
}
