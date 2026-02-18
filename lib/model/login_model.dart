class LoginModel {
  int? statusCode;
  Data? data;
  String? message;
  bool? success;
  var totalRecords;
  var recordsPerPage;

  LoginModel(
      {this.statusCode,
        this.data,
        this.message,
        this.success,
        this.totalRecords,
        this.recordsPerPage});

  LoginModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    message = json['message'];
    success = json['success'];
    totalRecords = json['totalRecords'];
    recordsPerPage = json['recordsPerPage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['statusCode'] = statusCode;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = message;
    data['success'] = success;
    data['totalRecords'] = totalRecords;
    data['recordsPerPage'] = recordsPerPage;
    return data;
  }
}

class Data {
  String? mobileNo;
  int? timeStamps;
  int? status;
  int? iV;
  String? sId;

  Data({this.mobileNo, this.timeStamps, this.status, this.iV, this.sId});

  Data.fromJson(Map<String, dynamic> json) {
    mobileNo = json['mobileNo'];
    timeStamps = json['timeStamps'];
    status = json['status'];
    iV = json['__v'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['mobileNo'] = mobileNo;
    data['timeStamps'] = timeStamps;
    data['status'] = status;
    data['__v'] = iV;
    data['_id'] = sId;
    return data;
  }
}
