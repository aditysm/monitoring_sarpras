// To parse this JSON data, do
//
//     final listItemModel = listItemModelFromJson(jsonString);

import 'dart:convert';

ListItemModel listItemModelFromJson(String str) =>
    ListItemModel.fromJson(json.decode(str));

String listItemModelToJson(ListItemModel data) => json.encode(data.toJson());

class ListItemModel {
  String? message;
  List<ItemModel>? data;

  ListItemModel({
    this.message,
    this.data,
  });

  factory ListItemModel.fromJson(Map<String, dynamic> json) => ListItemModel(
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<ItemModel>.from(
                json["data"]!.map((x) => ItemModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class ItemModel {
  int? id;
  int? categoryId;
  String? name;
  String? description;
  String? brand;
  dynamic model;
  dynamic serialNumber;
  DateTime? purchaseDate;
  double? purchasePrice;
  String? condition;
  String? status;
  String? location;
  dynamic photoUrl;
  int? createdBy;
  DateTime? createdAt;
  DateTime? updatedAt;

  ItemModel({
    this.id,
    this.categoryId,
    this.name,
    this.description,
    this.brand,
    this.model,
    this.serialNumber,
    this.purchaseDate,
    this.purchasePrice,
    this.condition,
    this.status,
    this.location,
    this.photoUrl,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
  });

  factory ItemModel.fromJson(Map<String, dynamic> json) => ItemModel(
        id: json["id"],
        categoryId: json["category_id"],
        name: json["name"],
        description: json["description"],
        brand: json["brand"],
        model: json["model"],
        serialNumber: json["serial_number"],
        purchaseDate: json["purchase_date"] == null
            ? null
            : DateTime.parse(json["purchase_date"]),
        purchasePrice: json["purchase_price"],
        condition: json["condition"],
        status: json["status"],
        location: json["location"],
        photoUrl: json["photo_url"],
        createdBy: json["created_by"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "category_id": categoryId,
        "name": name,
        "description": description,
        "brand": brand,
        "model": model,
        "serial_number": serialNumber,
        "purchase_date":
            "${purchaseDate!.year.toString().padLeft(4, '0')}-${purchaseDate!.month.toString().padLeft(2, '0')}-${purchaseDate!.day.toString().padLeft(2, '0')}",
        "purchase_price": purchasePrice,
        "condition": condition,
        "status": status,
        "location": location,
        "photo_url": photoUrl,
        "created_by": createdBy,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
