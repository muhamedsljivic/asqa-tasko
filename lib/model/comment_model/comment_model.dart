import 'package:flutter/material.dart';

class Comment {
  final String content;
  final String userName;
  final DateTime createdAt;

  Comment({
    required this.content,
    required this.userName,
    required this.createdAt,
  });
}
