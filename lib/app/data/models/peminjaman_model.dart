// To parse this JSON data, do
//
//     final listPeminjamanModel = listPeminjamanModelFromJson(jsonString);

import 'dart:convert';

ListPeminjamanModel listPeminjamanModelFromJson(String str) =>
    ListPeminjamanModel.fromJson(json.decode(str));

String listPeminjamanModelToJson(ListPeminjamanModel data) =>
    json.encode(data.toJson());

class ListPeminjamanModel {
  String? message;
  List<PeminjamanModel>? data;

  ListPeminjamanModel({
    this.message,
    this.data,
  });

  factory ListPeminjamanModel.fromJson(Map<String, dynamic> json) =>
      ListPeminjamanModel(
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<PeminjamanModel>.from(
                json["data"]!.map((x) => PeminjamanModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class PeminjamanModel {
  int? id;
  int? itemId;
  String? itemPhoto;
  int? borrowerId;
  String? borrowerName;
  DateTime? borrowDate;
  DateTime? expectedReturnDate;
  DateTime? actualReturnDate;
  String? purpose;
  String? itemName;
  String? status;
  int? approvedBy;
  DateTime? createdAt;

  PeminjamanModel({
    this.id,
    this.itemId,
    this.itemPhoto,
    this.borrowerId,
    this.borrowerName,
    this.itemName,
    this.borrowDate,
    this.expectedReturnDate,
    this.actualReturnDate,
    this.purpose,
    this.status,
    this.approvedBy,
    this.createdAt,
  });

  factory PeminjamanModel.fromJson(Map<String, dynamic> json) =>
      PeminjamanModel(
        id: json["id"],
        itemId: json["item_id"],
        itemName: json["item_name"],
        itemPhoto: json["item_photo"],
        borrowerId: json["borrower_id"],
        borrowerName: json["borrower_name"],
        borrowDate: json["borrow_date"] == null
            ? null
            : DateTime.parse(json["borrow_date"]),
        expectedReturnDate: json["expected_return_date"] == null
            ? null
            : DateTime.parse(json["expected_return_date"]),
        actualReturnDate: json["actual_return_date"] == null
            ? null
            : DateTime.parse(json["actual_return_date"]),
        purpose: json["purpose"],
        status: json["status"],
        approvedBy: json["approved_by"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "item_id": itemId,
        "borrower_id": borrowerId,
        "borrow_date":
            "${borrowDate!.year.toString().padLeft(4, '0')}-${borrowDate!.month.toString().padLeft(2, '0')}-${borrowDate!.day.toString().padLeft(2, '0')}",
        "expected_return_date":
            "${expectedReturnDate!.year.toString().padLeft(4, '0')}-${expectedReturnDate!.month.toString().padLeft(2, '0')}-${expectedReturnDate!.day.toString().padLeft(2, '0')}",
        "actual_return_date":
            "${actualReturnDate!.year.toString().padLeft(4, '0')}-${actualReturnDate!.month.toString().padLeft(2, '0')}-${actualReturnDate!.day.toString().padLeft(2, '0')}",
        "purpose": purpose,
        "status": status,
        "approved_by": approvedBy,
        "created_at": createdAt?.toIso8601String(),
      };
}
