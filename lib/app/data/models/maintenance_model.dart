// To parse this JSON data, do
//
//     final listMaintenancesModel = listMaintenancesModelFromJson(jsonString);

import 'dart:convert';

ListMaintenancesModel listMaintenancesModelFromJson(String str) =>
    ListMaintenancesModel.fromJson(json.decode(str));

String listMaintenancesModelToJson(ListMaintenancesModel data) =>
    json.encode(data.toJson());

class ListMaintenancesModel {
  String? message;
  List<MaintenanceModel>? data;

  ListMaintenancesModel({
    this.message,
    this.data,
  });

  factory ListMaintenancesModel.fromJson(Map<String, dynamic> json) =>
      ListMaintenancesModel(
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<MaintenanceModel>.from(
                json["data"]!.map((x) => MaintenanceModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class MaintenanceModel {
  int? id;
  int? itemId;
  String? itemName;
  String? itemPhoto;
  int? reportedBy;
  String? reportedByName;
  String? issueDescription;
  String? repairDescription;
  double? cost;
  String? status;
  String? technician;
  DateTime? startDate;
  DateTime? endDate;
  DateTime? createdAt;

  MaintenanceModel({
    this.id,
    this.itemId,
    this.itemName,
    this.reportedBy,
    this.reportedByName,
    this.issueDescription,
    this.repairDescription,
    this.cost,
    this.itemPhoto,
    this.status,
    this.technician,
    this.startDate,
    this.endDate,
    this.createdAt,
  });

  factory MaintenanceModel.fromJson(Map<String, dynamic> json) =>
      MaintenanceModel(
        id: json["id"],
        itemId: json["item_id"],
        itemName: json["item_name"],
        reportedBy: json["reported_by"],
        reportedByName: json["reported_by_name"],
        issueDescription: json["issue_description"],
        repairDescription: json["repair_description"],
        itemPhoto: json["item_photo"],
        cost: json["cost"],
        status: json["status"],
        technician: json["technician"],
        startDate: json["start_date"] == null
            ? null
            : DateTime.parse(json["start_date"]),
        endDate:
            json["end_date"] == null ? null : DateTime.parse(json["end_date"]),
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "item_id": itemId,
        "item_name": itemName,
        "reported_by": reportedBy,
        "reported_by_name": reportedByName,
        "issue_description": issueDescription,
        "repair_description": repairDescription,
        "cost": cost,
        "status": status,
        "technician": technician,
        "start_date":
            "${startDate!.year.toString().padLeft(4, '0')}-${startDate!.month.toString().padLeft(2, '0')}-${startDate!.day.toString().padLeft(2, '0')}",
        "end_date":
            "${endDate!.year.toString().padLeft(4, '0')}-${endDate!.month.toString().padLeft(2, '0')}-${endDate!.day.toString().padLeft(2, '0')}",
        "created_at": createdAt?.toIso8601String(),
      };
}
