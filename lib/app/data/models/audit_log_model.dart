// To parse this JSON data, do
//
//     final listAuditLogModel = listAuditLogModelFromJson(jsonString);

import 'dart:convert';

ListAuditLogModel listAuditLogModelFromJson(String str) =>
    ListAuditLogModel.fromJson(json.decode(str));

String listAuditLogModelToJson(ListAuditLogModel data) =>
    json.encode(data.toJson());

class ListAuditLogModel {
  String? message;
  List<AuditLog>? data;

  ListAuditLogModel({
    this.message,
    this.data,
  });

  factory ListAuditLogModel.fromJson(Map<String, dynamic> json) =>
      ListAuditLogModel(
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<AuditLog>.from(json["data"]!.map((x) => AuditLog.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class AuditLog {
  int? id;
  int? userId;
  String? userName;
  String? action;
  String? tableName;
  int? recordId;
  OldValues? oldValues;
  NewValues? newValues;
  String? ipAddress;
  DateTime? createdAt;

  AuditLog({
    this.id,
    this.userId,
    this.userName,
    this.action,
    this.tableName,
    this.recordId,
    this.oldValues,
    this.newValues,
    this.ipAddress,
    this.createdAt,
  });

  factory AuditLog.fromJson(Map<String, dynamic> json) => AuditLog(
        id: json["id"],
        userId: json["user_id"],
        userName: json["user_name"],
        action: json["action"],
        tableName: json["table_name"],
        recordId: json["record_id"],
        oldValues: json["old_values"] == null
            ? null
            : OldValues.fromJson(json["old_values"]),
        newValues: json["new_values"] == null
            ? null
            : NewValues.fromJson(json["new_values"]),
        ipAddress: json["ip_address"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "user_name": userName,
        "action": action,
        "table_name": tableName,
        "record_id": recordId,
        "old_values": oldValues?.toJson(),
        "new_values": newValues?.toJson(),
        "ip_address": ipAddress,
        "created_at": createdAt?.toIso8601String(),
      };
}

class NewValues {
  String? namaBarang;
  String? kondisi;
  String? lokasi;
  String? status;
  DateTime? tanggalKembali;

  NewValues({
    this.namaBarang,
    this.kondisi,
    this.lokasi,
    this.status,
    this.tanggalKembali,
  });

  factory NewValues.fromJson(Map<String, dynamic> json) => NewValues(
        namaBarang: json["nama_barang"],
        kondisi: json["kondisi"],
        lokasi: json["lokasi"],
        status: json["status"],
        tanggalKembali: json["tanggal_kembali"] == null
            ? null
            : DateTime.parse(json["tanggal_kembali"]),
      );

  Map<String, dynamic> toJson() => {
        "nama_barang": namaBarang,
        "kondisi": kondisi,
        "lokasi": lokasi,
        "status": status,
        "tanggal_kembali":
            "${tanggalKembali!.year.toString().padLeft(4, '0')}-${tanggalKembali!.month.toString().padLeft(2, '0')}-${tanggalKembali!.day.toString().padLeft(2, '0')}",
      };
}

class OldValues {
  String? status;
  int? barangId;
  String? keterangan;

  OldValues({
    this.status,
    this.barangId,
    this.keterangan,
  });

  factory OldValues.fromJson(Map<String, dynamic> json) => OldValues(
        status: json["status"],
        barangId: json["barang_id"],
        keterangan: json["keterangan"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "barang_id": barangId,
        "keterangan": keterangan,
      };
}
