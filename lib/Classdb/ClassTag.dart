class Stock {
  final String pCheckNo;
  final String pStatus;
  final String pRemark;
  final int pid;

  Stock(this.pCheckNo, this.pStatus, this.pRemark, this.pid);

  Stock.fromJson(Map<String, dynamic> json)
      : pCheckNo = json['pCheckNo'],
        pStatus = json['pStatus'],
        pRemark = json['pRemark'],
        pid = json['pid'];

  Map<String, dynamic> toJson() => {
        'pCheckNo': pCheckNo,
        'pStatus': pStatus,
        'pRemark': pRemark,
        'pid': pid,
      };
}

class SetTAG {
  final String pTag;
  final String pCheckNo;
  final String pStatus;

  SetTAG(this.pTag, this.pCheckNo, this.pStatus);

  SetTAG.fromJson(Map<String, dynamic> json)
      : pTag = json['pTag'],
        pCheckNo = json['pCheckNo'],
        pStatus = json['pStatus'];

  Map<String, dynamic> toJson() => {
        'pTag': pTag,
        'pCheckNo': pCheckNo,
        'pStatus': pStatus,
      };
}

class ListTAG {
  final int pZone;
  final String pPartNo;
  final String pPartName;
  final double pQty;
  final String pLot;
  final int pid;
  final String pTag;
  final String pOfTag;

  ListTAG(this.pZone, this.pPartNo, this.pPartName, this.pQty, this.pLot,
      this.pid, this.pTag, this.pOfTag);

  ListTAG.fromJson(Map<String, dynamic> json)
      : pZone = json['pZone'],
        pPartNo = json['pPartNo'],
        pPartName = json['pPartName'],
        pQty = json['pQty'],
        pLot = json['pLot'],
        pid = json['pid'],
        pTag = json['pTag'],
        pOfTag = json['pOfTag'];

  Map<String, dynamic> toJson() => {
        'pZone': pZone,
        'pPartNo': pPartNo,
        'pPartName': pPartName,
        'pQty': pQty,
        'pLot': pLot,
        'pid': pid,
        'pTag': pTag,
        'pOfTag': pOfTag
      };
}

class AddTag {
  final String pTag;
  final String pCheckNo;
  final String pLocation;
  final int pQty;
  final String pLotNo;
  final String pStatus;
  final String pUser;
  final String pEmi;

  AddTag(this.pTag, this.pCheckNo, this.pLocation, this.pQty, this.pLotNo,
      this.pStatus, this.pUser, this.pEmi);

  AddTag.fromJson(Map<String, dynamic> json)
      : pTag = json['pTag'],
        pCheckNo = json['pCheckNo'],
        pLocation = json['pLocation'],
        pQty = json['pQty'],
        pLotNo = json['pLotNo'],
        pStatus = json['pStatus'],
        pUser = json['pUser'],
        pEmi = json['pEmi'];

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['pTag'] = pTag;
    data['pCheckNo'] = pCheckNo;
    data['pLocation'] = pLocation;
    data['pQty'] = pQty;
    data['pLotNo'] = pLotNo;
    data['pStatus'] = pStatus;
    data['pUser'] = pUser;
    data['pEmi'] = pEmi;
    return data;
  }
}

class GetTag {
  String? pDocType;
  String? pDocNo;
  int? pQty;
  int? pSNP;
  String? pLot;
  String? pOfTag;
  String? pPartNo;
  String? pDate;
  String? pPartName;

  GetTag(
      {this.pDocType,
      this.pDocNo,
      this.pQty,
      this.pSNP,
      this.pLot,
      this.pOfTag,
      this.pPartNo,
      this.pDate,
      this.pPartName});

  GetTag.fromJson(Map<String, dynamic> json) {
    pDocType = json['pDocType'];
    pDocNo = json['pDocNo'];
    pQty = json['pQty'];
    pSNP = json['pSNP'];
    pLot = json['pLot'];
    pOfTag = json['pOfTag'];
    pPartNo = json['pPartNo'];
    pDate = json['pDate'];
    pPartName = json['pPartName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['pDocType'] = pDocType;
    data['pDocNo'] = pDocNo;
    data['pQty'] = pQty;
    data['pSNP'] = pSNP;
    data['pLot'] = pLot;
    data['pOfTag'] = pOfTag;
    data['pPartNo'] = pPartNo;
    data['pDate'] = pDate;
    data['pPartName'] = pPartName;
    return data;
  }
}

class ListBOM {
  String? wONo;
  int? lno;
  String? partNo;
  double? qTY;
  String? status;
  String? partName;
  double? scanQty;
  double? qtyStock;
  double? qtyOnDelay;
  double? qtyOnPur;
  double? qtyOnDay;

  ListBOM(
      {this.wONo,
      this.lno,
      this.partNo,
      this.qTY,
      this.status,
      this.partName,
      this.scanQty,
      this.qtyStock,
      this.qtyOnDelay,
      this.qtyOnPur,
      this.qtyOnDay});

  ListBOM.fromJson(Map<String, dynamic> json) {
    wONo = json['WONo'];
    lno = json['Lno'];
    partNo = json['PartNo'];
    qTY = json['QTY'];
    status = json['Status'];
    partName = json['PartName'];
    scanQty = json['ScanQty'];
    qtyStock = json['QtyStock'];
    qtyOnDelay = json['QtyOnDelay'];
    qtyOnPur = json['QtyOnPur'];
    qtyOnDay = json['QtyOnDay'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['WONo'] = wONo;
    data['Lno'] = lno;
    data['PartNo'] = partNo;
    data['QTY'] = qTY;
    data['Status'] = status;
    data['PartName'] = partName;
    data['ScanQty'] = scanQty;
    data['QtyStock'] = qtyStock;
    data['QtyOnDelay'] = qtyOnDelay;
    data['QtyOnPur'] = qtyOnPur;
    data['QtyOnDay'] = qtyOnDay;
    return data;
  }
}

class WOList {
  String? wONo;
  String? description;
  String? sStatus;
  String? partNo;
  String? invtType;
  String? wODate;
  String? finishDate;
  String? locationCode;
  String? lotNo;
  double? quantity;
  String? createBy;
  int? workShift;
  String? itemCat;
  String? checkStatus;
  String? dN;

  WOList(
      {this.wONo,
      this.description,
      this.sStatus,
      this.partNo,
      this.invtType,
      this.wODate,
      this.finishDate,
      this.locationCode,
      this.lotNo,
      this.quantity,
      this.createBy,
      this.workShift,
      this.itemCat,
      this.checkStatus,
      this.dN});

  WOList.fromJson(Map<String, dynamic> json) {
    wONo = json['WONo'];
    description = json['Description'];
    sStatus = json['_Status'];
    partNo = json['PartNo'];
    invtType = json['InvtType'];
    wODate = json['WODate'];
    finishDate = json['FinishDate'];
    locationCode = json['Location_Code'];
    lotNo = json['LotNo'];
    quantity = json['Quantity'];
    createBy = json['CreateBy'];
    workShift = json['Work_Shift'];
    itemCat = json['ItemCat'];
    checkStatus = json['CheckStatus'];
    dN = json['DN'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['WONo'] = this.wONo;
    data['Description'] = this.description;
    data['_Status'] = this.sStatus;
    data['PartNo'] = this.partNo;
    data['InvtType'] = this.invtType;
    data['WODate'] = this.wODate;
    data['FinishDate'] = this.finishDate;
    data['Location_Code'] = this.locationCode;
    data['LotNo'] = this.lotNo;
    data['Quantity'] = this.quantity;
    data['CreateBy'] = this.createBy;
    data['Work_Shift'] = this.workShift;
    data['ItemCat'] = this.itemCat;
    data['CheckStatus'] = this.checkStatus;
    data['DN'] = this.dN;
    return data;
  }
}

class GuideLot {
  int? lno;
  String? postingDate;
  String? lotNo;
  String? itemNo;
  double? remainingQuantity;
  String? locationCode;

  GuideLot(
      {this.lno,
      this.postingDate,
      this.lotNo,
      this.itemNo,
      this.remainingQuantity,
      this.locationCode});

  GuideLot.fromJson(Map<String, dynamic> json) {
    lno = json['Lno'];
    postingDate = json['Posting_Date'];
    lotNo = json['Lot_No_'];
    itemNo = json['Item_No_'];
    remainingQuantity = json['Remaining_Quantity'];
    locationCode = json['Location_Code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Lno'] = this.lno;
    data['Posting_Date'] = this.postingDate;
    data['Lot_No_'] = this.lotNo;
    data['Item_No_'] = this.itemNo;
    data['Remaining_Quantity'] = this.remainingQuantity;
    data['Location_Code'] = this.locationCode;
    return data;
  }
}

class ListSparePart {
  int? rowNumber;
  String? partNo;
  int? id;
  String? pKTAG;
  String? lotNo;
  double? quantity;
  String? scanDate;
  String? scanBy;

  ListSparePart(
      {this.rowNumber,
      this.partNo,
      this.id,
      this.pKTAG,
      this.lotNo,
      this.quantity,
      this.scanDate,
      this.scanBy});

  ListSparePart.fromJson(Map<String, dynamic> json) {
    rowNumber = json['RowNumber'];
    partNo = json['PartNo'];
    id = json['id'];
    pKTAG = json['PKTAG'];
    lotNo = json['LotNo'];
    quantity = json['Quantity'];
    scanDate = json['ScanDate'];
    scanBy = json['ScanBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['RowNumber'] = this.rowNumber;
    data['PartNo'] = this.partNo;
    data['id'] = this.id;
    data['PKTAG'] = this.pKTAG;
    data['LotNo'] = this.lotNo;
    data['Quantity'] = this.quantity;
    data['ScanDate'] = this.scanDate;
    data['ScanBy'] = this.scanBy;
    return data;
  }
}

class WOStatusPX {
  String? wONo;
  String? pDesc;
  String? partNo;
  String? wODate;
  String? finishDate;
  String? lotNo;
  double? quantity;
  String? scanDate;
  String? dN;
  String? itemCat;
  String? remark;
  double? pReceipt;
  double? pNG;
  double? cOKC;
  double? cNGC;

  WOStatusPX(
      {this.wONo,
      this.pDesc,
      this.partNo,
      this.wODate,
      this.finishDate,
      this.lotNo,
      this.quantity,
      this.scanDate,
      this.dN,
      this.itemCat,
      this.remark,
      this.pReceipt,
      this.pNG,
      this.cOKC,
      this.cNGC});

  WOStatusPX.fromJson(Map<String, dynamic> json) {
    wONo = json['WONo'];
    pDesc = json['pDesc'];
    partNo = json['PartNo'];
    wODate = json['WODate'];
    finishDate = json['FinishDate'];
    lotNo = json['LotNo'];
    quantity = json['Quantity'];
    scanDate = json['ScanDate'];
    dN = json['DN'];
    itemCat = json['ItemCat'];
    remark = json['Remark'];
    pReceipt = json['pReceipt'];
    pNG = json['pNG'];
    cOKC = json['C_OK_C'];
    cNGC = json['C_NG_C'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['WONo'] = this.wONo;
    data['pDesc'] = this.pDesc;
    data['PartNo'] = this.partNo;
    data['WODate'] = this.wODate;
    data['FinishDate'] = this.finishDate;
    data['LotNo'] = this.lotNo;
    data['Quantity'] = this.quantity;
    data['ScanDate'] = this.scanDate;
    data['DN'] = this.dN;
    data['ItemCat'] = this.itemCat;
    data['Remark'] = this.remark;
    data['pReceipt'] = this.pReceipt;
    data['pNG'] = this.pNG;
    data['C_OK_C'] = this.cOKC;
    data['C_NG_C'] = this.cNGC;
    return data;
  }
}
