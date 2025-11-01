// To parse this JSON data, do
//
//     final listPenghapusanModel = listPenghapusanModelFromJson(jsonString);

import 'dart:convert';

ListPenghapusanModel listPenghapusanModelFromJson(String str) => ListPenghapusanModel.fromJson(json.decode(str));

String listPenghapusanModelToJson(ListPenghapusanModel data) => json.encode(data.toJson());

class ListPenghapusanModel {
    String? message;
    List<PenghapusanModel>? data;

    ListPenghapusanModel({
        this.message,
        this.data,
    });

    factory ListPenghapusanModel.fromJson(Map<String, dynamic> json) => ListPenghapusanModel(
        message: json["message"],
        data: json["data"] == null ? [] : List<PenghapusanModel>.from(json["data"]!.map((x) => PenghapusanModel.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    };
}

class PenghapusanModel {
    int? id;
    int? itemId;
    String? itemName;
    String? itemPhoto;
    int? requestedBy;
    String? requestedByName;
    String? reason;
    String? status;
    int? approvedBy;
    DateTime? approvedAt;
    DateTime? createdAt;

    PenghapusanModel({
        this.id,
        this.itemId,
        this.itemName,
        this.itemPhoto,
        this.requestedBy,
        this.requestedByName,
        this.reason,
        this.status,
        this.approvedBy,
        this.approvedAt,
        this.createdAt,
    });

    factory PenghapusanModel.fromJson(Map<String, dynamic> json) => PenghapusanModel(
        id: json["id"],
        itemId: json["item_id"],
        itemName: json["item_name"],
        itemPhoto: json["item_photo"],
        requestedBy: json["requested_by"],
        requestedByName: json["requested_by_name"],
        reason: json["reason"],
        status: json["status"],
        approvedBy: json["approved_by"],
        approvedAt: json["approved_at"] == null ? null : DateTime.parse(json["approved_at"]),
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "item_id": itemId,
        "item_name": itemName,
        "item_photo": itemPhoto,
        "requested_by": requestedBy,
        "requested_by_name": requestedByName,
        "reason": reason,
        "status": status,
        "approved_by": approvedBy,
        "approved_at": approvedAt?.toIso8601String(),
        "created_at": createdAt?.toIso8601String(),
    };
}
