// To parse this JSON data, do
//
//     final listGuruModel = listGuruModelFromJson(jsonString);

import 'dart:convert';

ListGuruModel listGuruModelFromJson(String str) =>
    ListGuruModel.fromJson(json.decode(str));

String listGuruModelToJson(ListGuruModel data) => json.encode(data.toJson());

class ListGuruModel {
  String? message;
  List<GuruModel>? data;

  ListGuruModel({
    this.message,
    this.data,
  });

  factory ListGuruModel.fromJson(Map<String, dynamic> json) => ListGuruModel(
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<GuruModel>.from(json["data"]!.map((x) => GuruModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class GuruModel {
  int? id;
  String? username;
  String? email;
  String? passwordHash;
  String? role;
  String? fullName;
  String? department;
  bool? isActive;
  DateTime? createdAt;
  DateTime? updatedAt;

  GuruModel({
    this.id,
    this.username,
    this.email,
    this.passwordHash,
    this.role,
    this.fullName,
    this.department,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory GuruModel.fromJson(Map<String, dynamic> json) => GuruModel(
        id: json["id"],
        username: json["username"],
        email: json["email"],
        passwordHash: json["password_hash"],
        role: json["role"],
        fullName: json["full_name"],
        department: json["department"],
        isActive: json["is_active"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "username": username,
        "email": email,
        "password_hash": passwordHash,
        "role": role,
        "full_name": fullName,
        "department": department,
        "is_active": isActive,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
