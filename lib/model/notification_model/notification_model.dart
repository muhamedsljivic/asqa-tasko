import 'package:intl/intl.dart';
import 'dart:convert';

class PublicProfileModel {
  final String? profileImage;
  final String? name;
  final String? status;

  PublicProfileModel({
    this.profileImage,
    this.name,
    this.status,
  });

  factory PublicProfileModel.fromJson(Map<String, dynamic> json) {
    return PublicProfileModel(
      profileImage: json['profile_picture'],
      name: json['name'],
      status: json['status'],
    );
  }
}

class NotificationModel {
  final int id;
  final String type;
  final Map<String, dynamic> data;
  final bool read;
  final DateTime createdAt;
  final DateTime updatedAt;
  final PublicProfileModel? user;
  final int? connectionId;

  NotificationModel({
    required this.id,
    required this.type,
    required this.data,
    required this.read,
    required this.createdAt,
    required this.updatedAt,
    this.user,
    this.connectionId,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'],
      type: json['type'],
      data: jsonDecode(json['data']),
      read: json['read'] == 1,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      user: json['user'] != null
          ? PublicProfileModel.fromJson(json['user'])
          : null,
      connectionId: json['connection_id'],
    );
  }

  // Metoda za formatiranje datuma
  String getFormattedCreatedAt() {
    return DateFormat('yyyy-MM-dd HH:mm').format(createdAt);
  }

  String getFormattedUpdatedAt() {
    return DateFormat('yyyy-MM-dd HH:mm').format(updatedAt);
  }
}
