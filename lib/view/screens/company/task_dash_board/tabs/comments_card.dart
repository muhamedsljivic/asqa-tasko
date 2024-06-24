import 'package:flutter/material.dart';
import 'package:task_management_app/model/comment_model/comment_model.dart';

class CommentsCard extends StatelessWidget {
  final Comment comment;

  const CommentsCard({Key? key, required this.comment}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            comment.content,
            style: TextStyle(fontSize: 14),
          ),
          SizedBox(height: 8),
          Text(
            'Commented by: ${comment.userName}',
            style: TextStyle(color: Colors.grey),
          ),
          Text(
            'Commented on: ${comment.createdAt}',
            style: TextStyle(color: Colors.grey),
          ),
          SizedBox(height: 8),
          Divider(),
        ],
      ),
    );
  }
}
