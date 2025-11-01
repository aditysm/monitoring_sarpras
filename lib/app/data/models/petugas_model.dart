// To parse this JSON data, do
//
//     final listPetugasModel = listPetugasModelFromJson(jsonString);

import 'dart:convert';

ListPetugasModel listPetugasModelFromJson(String str) =>
    ListPetugasModel.fromJson(json.decode(str));

String listPetugasModelToJson(ListPetugasModel data) =>
    json.encode(data.toJson());

class ListPetugasModel {
  String? message;
  List<PetugasModel>? data;

  ListPetugasModel({
    this.message,
    this.data,
  });

  factory ListPetugasModel.fromJson(Map<String, dynamic> json) =>
      ListPetugasModel(
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<PetugasModel>.from(json["data"]!.map((x) => PetugasModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class PetugasModel {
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

  PetugasModel({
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

  factory PetugasModel.fromJson(Map<String, dynamic> json) => PetugasModel(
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
