// To parse this JSON data, do
//
//     final listLaporanPeminjamanModel = listLaporanPeminjamanModelFromJson(jsonString);

import 'dart:convert';

ListLaporanPeminjamanModel listLaporanPeminjamanModelFromJson(String str) => ListLaporanPeminjamanModel.fromJson(json.decode(str));

String listLaporanPeminjamanModelToJson(ListLaporanPeminjamanModel data) => json.encode(data.toJson());

class ListLaporanPeminjamanModel {
    String? message;
    String? periode;
    DateTime? createdAt;
    List<LaporanPeminjamanModel>? data;
    Summary? summary;

    ListLaporanPeminjamanModel({
        this.message,
        this.periode,
        this.createdAt,
        this.data,
        this.summary,
    });

    factory ListLaporanPeminjamanModel.fromJson(Map<String, dynamic> json) => ListLaporanPeminjamanModel(
        message: json["message"],
        periode: json["periode"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        data: json["data"] == null ? [] : List<LaporanPeminjamanModel>.from(json["data"]!.map((x) => LaporanPeminjamanModel.fromJson(x))),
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

class LaporanPeminjamanModel {
    int? id;
    int? itemId;
    String? itemName;
    String? serialNumber;
    int? jumlah;
    int? borrowerId;
    String? borrowerName;
    String? department;
    DateTime? borrowDate;
    DateTime? expectedReturnDate;
    DateTime? actualReturnDate;
    String? status;
    String? purpose;
    int? approvedBy;
    String? approvedByName;

    LaporanPeminjamanModel({
        this.id,
        this.itemId,
        this.itemName,
        this.serialNumber,
        this.jumlah,
        this.borrowerId,
        this.borrowerName,
        this.department,
        this.borrowDate,
        this.expectedReturnDate,
        this.actualReturnDate,
        this.status,
        this.purpose,
        this.approvedBy,
        this.approvedByName,
    });

    factory LaporanPeminjamanModel.fromJson(Map<String, dynamic> json) => LaporanPeminjamanModel(
        id: json["id"],
        itemId: json["item_id"],
        itemName: json["item_name"],
        serialNumber: json["serial_number"],
        jumlah: json["jumlah"],
        borrowerId: json["borrower_id"],
        borrowerName: json["borrower_name"],
        department: json["department"],
        borrowDate: json["borrow_date"] == null ? null : DateTime.parse(json["borrow_date"]),
        expectedReturnDate: json["expected_return_date"] == null ? null : DateTime.parse(json["expected_return_date"]),
        actualReturnDate: json["actual_return_date"] == null ? null : DateTime.parse(json["actual_return_date"]),
        status: json["status"],
        purpose: json["purpose"],
        approvedBy: json["approved_by"],
        approvedByName: json["approved_by_name"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "item_id": itemId,
        "item_name": itemName,
        "serial_number": serialNumber,
        "jumlah": jumlah,
        "borrower_id": borrowerId,
        "borrower_name": borrowerName,
        "department": department,
        "borrow_date": "${borrowDate!.year.toString().padLeft(4, '0')}-${borrowDate!.month.toString().padLeft(2, '0')}-${borrowDate!.day.toString().padLeft(2, '0')}",
        "expected_return_date": "${expectedReturnDate!.year.toString().padLeft(4, '0')}-${expectedReturnDate!.month.toString().padLeft(2, '0')}-${expectedReturnDate!.day.toString().padLeft(2, '0')}",
        "actual_return_date": "${actualReturnDate!.year.toString().padLeft(4, '0')}-${actualReturnDate!.month.toString().padLeft(2, '0')}-${actualReturnDate!.day.toString().padLeft(2, '0')}",
        "status": status,
        "purpose": purpose,
        "approved_by": approvedBy,
        "approved_by_name": approvedByName,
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
