import 'dart:convert'; // Dodano za korištenje jsonDecode

class NotificationModel {
  final int id;
  final String type;
  final Map<String, dynamic> data;
  final bool read;
  final DateTime createdAt;
  final DateTime updatedAt;

  NotificationModel({
    required this.id,
    required this.type,
    required this.data,
    required this.read,
    required this.createdAt,
    required this.updatedAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    // Dekodiranje data polja iz stringa u Map
    Map<String, dynamic> dataMap = {};
    if (json['data'] is String) {
      try {
        dataMap = jsonDecode(json['data']);
      } catch (e) {
        print('Greška pri dekodiranju data polja: $e');
      }
    } else {
      dataMap = json['data'];
    }

    // Konverzija int u bool za polje read
    bool readStatus = json['read'] == 1;

    return NotificationModel(
      id: json['id'],
      type: json['type'],
      data: dataMap,
      read: readStatus,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }
}
