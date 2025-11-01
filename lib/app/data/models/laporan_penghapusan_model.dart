// To parse this JSON data, do
//
//     final listLaporanPenghapusanModel = listLaporanPenghapusanModelFromJson(jsonString);

import 'dart:convert';

ListLaporanPenghapusanModel listLaporanPenghapusanModelFromJson(String str) =>
    ListLaporanPenghapusanModel.fromJson(json.decode(str));

String listLaporanPenghapusanModelToJson(ListLaporanPenghapusanModel data) =>
    json.encode(data.toJson());

class ListLaporanPenghapusanModel {
  String? message;
  String? periode;
  DateTime? createdAt;
  List<LaporanPenghapusanModel>? data;
  SummaryPenghapusan? summary;

  ListLaporanPenghapusanModel({
    this.message,
    this.periode,
    this.createdAt,
    this.data,
    this.summary,
  });

  factory ListLaporanPenghapusanModel.fromJson(Map<String, dynamic> json) =>
      ListLaporanPenghapusanModel(
        message: json["message"],
        periode: json["periode"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        data: json["data"] == null
            ? []
            : List<LaporanPenghapusanModel>.from(json["data"]!
                .map((x) => LaporanPenghapusanModel.fromJson(x))),
        summary: json["summary"] == null
            ? null
            : SummaryPenghapusan.fromJson(json["summary"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "periode": periode,
        "created_at": createdAt?.toIso8601String(),
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
        "summary": summary?.toJson(),
      };
}

class LaporanPenghapusanModel {
  int? id;
  int? itemId;
  String? itemName;
  String? serialNumber;
  String? department;
  DateTime? deletionDate;
  String? reason;
  int? deletedBy;
  String? deletedByName;
  String? approvedByName;
  String? status;

  LaporanPenghapusanModel({
    this.id,
    this.itemId,
    this.itemName,
    this.serialNumber,
    this.department,
    this.deletionDate,
    this.reason,
    this.deletedBy,
    this.deletedByName,
    this.approvedByName,
    this.status,
  });

  factory LaporanPenghapusanModel.fromJson(Map<String, dynamic> json) =>
      LaporanPenghapusanModel(
        id: json["id"],
        itemId: json["item_id"],
        itemName: json["item_name"],
        serialNumber: json["serial_number"],
        department: json["department"],
        deletionDate: json["deletion_date"] == null
            ? null
            : DateTime.parse(json["deletion_date"]),
        reason: json["reason"],
        deletedBy: json["deleted_by"],
        deletedByName: json["deleted_by_name"],
        approvedByName: json["approved_by_name"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "item_id": itemId,
        "item_name": itemName,
        "serial_number": serialNumber,
        "department": department,
        "deletion_date": deletionDate == null
            ? null
            : "${deletionDate!.year.toString().padLeft(4, '0')}-${deletionDate!.month.toString().padLeft(2, '0')}-${deletionDate!.day.toString().padLeft(2, '0')}",
        "reason": reason,
        "deleted_by": deletedBy,
        "deleted_by_name": deletedByName,
        "approved_by_name": approvedByName,
        "status": status,
      };
}

class SummaryPenghapusan {
  int? totalTransaksi;
  int? totalBarangDihapus;
  int? barangRusak;
  int? barangHilang;
  int? barangKadaluarsa;

  SummaryPenghapusan({
    this.totalTransaksi,
    this.totalBarangDihapus,
    this.barangRusak,
    this.barangHilang,
    this.barangKadaluarsa,
  });

  factory SummaryPenghapusan.fromJson(Map<String, dynamic> json) =>
      SummaryPenghapusan(
        totalTransaksi: json["total_transaksi"],
        totalBarangDihapus: json["total_barang_dihapus"],
        barangRusak: json["barang_rusak"],
        barangHilang: json["barang_hilang"],
        barangKadaluarsa: json["barang_kadaluarsa"],
      );

  Map<String, dynamic> toJson() => {
        "total_transaksi": totalTransaksi,
        "total_barang_dihapus": totalBarangDihapus,
        "barang_rusak": barangRusak,
        "barang_hilang": barangHilang,
        "barang_kadaluarsa": barangKadaluarsa,
      };
}
