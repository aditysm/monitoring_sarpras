// To parse this JSON data, do
//
//     final listLaporanMaintenanceModel = listLaporanMaintenanceModelFromJson(jsonString);

import 'dart:convert';

ListLaporanMaintenanceModel listLaporanMaintenanceModelFromJson(String str) => ListLaporanMaintenanceModel.fromJson(json.decode(str));

String listLaporanMaintenanceModelToJson(ListLaporanMaintenanceModel data) => json.encode(data.toJson());

class ListLaporanMaintenanceModel {
    String? message;
    String? periode;
    DateTime? createdAt;
    List<LaporanMaintenanceModel>? data;
    Summary? summary;

    ListLaporanMaintenanceModel({
        this.message,
        this.periode,
        this.createdAt,
        this.data,
        this.summary,
    });

    factory ListLaporanMaintenanceModel.fromJson(Map<String, dynamic> json) => ListLaporanMaintenanceModel(
        message: json["message"],
        periode: json["periode"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        data: json["data"] == null ? [] : List<LaporanMaintenanceModel>.from(json["data"]!.map((x) => LaporanMaintenanceModel.fromJson(x))),
        summary: json["summary"] == null ? null : Summary.fromJson(json["summary"]),
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "periode": periode,
        "created_at": createdAt?.toIso8601String(),
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
        "summary": summary?.toJson(),
    };
}

class LaporanMaintenanceModel {
    int? id;
    int? itemId;
    String? itemName;
    String? serialNumber;
    int? reportedBy;
    String? reportedByName;
    String? department;
    DateTime? issueDate;
    DateTime? maintenanceDate;
    DateTime? completedDate;
    String? status;
    String? issueDescription;
    String? actionTaken;
    int? handledBy;
    String? handledByName;
    int? cost;

    LaporanMaintenanceModel({
        this.id,
        this.itemId,
        this.itemName,
        this.serialNumber,
        this.reportedBy,
        this.reportedByName,
        this.department,
        this.issueDate,
        this.maintenanceDate,
        this.completedDate,
        this.status,
        this.issueDescription,
        this.actionTaken,
        this.handledBy,
        this.handledByName,
        this.cost,
    });

    factory LaporanMaintenanceModel.fromJson(Map<String, dynamic> json) => LaporanMaintenanceModel(
        id: json["id"],
        itemId: json["item_id"],
        itemName: json["item_name"],
        serialNumber: json["serial_number"],
        reportedBy: json["reported_by"],
        reportedByName: json["reported_by_name"],
        department: json["department"],
        issueDate: json["issue_date"] == null ? null : DateTime.parse(json["issue_date"]),
        maintenanceDate: json["maintenance_date"] == null ? null : DateTime.parse(json["maintenance_date"]),
        completedDate: json["completed_date"] == null ? null : DateTime.parse(json["completed_date"]),
        status: json["status"],
        issueDescription: json["issue_description"],
        actionTaken: json["action_taken"],
        handledBy: json["handled_by"],
        handledByName: json["handled_by_name"],
        cost: json["cost"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "item_id": itemId,
        "item_name": itemName,
        "serial_number": serialNumber,
        "reported_by": reportedBy,
        "reported_by_name": reportedByName,
        "department": department,
        "issue_date": "${issueDate!.year.toString().padLeft(4, '0')}-${issueDate!.month.toString().padLeft(2, '0')}-${issueDate!.day.toString().padLeft(2, '0')}",
        "maintenance_date": "${maintenanceDate!.year.toString().padLeft(4, '0')}-${maintenanceDate!.month.toString().padLeft(2, '0')}-${maintenanceDate!.day.toString().padLeft(2, '0')}",
        "completed_date": "${completedDate!.year.toString().padLeft(4, '0')}-${completedDate!.month.toString().padLeft(2, '0')}-${completedDate!.day.toString().padLeft(2, '0')}",
        "status": status,
        "issue_description": issueDescription,
        "action_taken": actionTaken,
        "handled_by": handledBy,
        "handled_by_name": handledByName,
        "cost": cost,
    };
}

class Summary {
    int? totalTransaksi;
    int? totalBarangDipinjam;
    int? barangDikembalikan;
    int? barangTerlambat;
    int? barangRusak;
    int? barangHilang;

    Summary({
        this.totalTransaksi,
        this.totalBarangDipinjam,
        this.barangDikembalikan,
        this.barangTerlambat,
        this.barangRusak,
        this.barangHilang,
    });

    factory Summary.fromJson(Map<String, dynamic> json) => Summary(
        totalTransaksi: json["total_transaksi"],
        totalBarangDipinjam: json["total_barang_dipinjam"],
        barangDikembalikan: json["barang_dikembalikan"],
        barangTerlambat: json["barang_terlambat"],
        barangRusak: json["barang_rusak"],
        barangHilang: json["barang_hilang"],
    );

    Map<String, dynamic> toJson() => {
        "total_transaksi": totalTransaksi,
        "total_barang_dipinjam": totalBarangDipinjam,
        "barang_dikembalikan": barangDikembalikan,
        "barang_terlambat": barangTerlambat,
        "barang_rusak": barangRusak,
        "barang_hilang": barangHilang,
    };
}
