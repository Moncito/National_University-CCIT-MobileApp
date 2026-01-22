import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {
  final String username;
  final String content;

  const PostCard({
    super.key,
    required this.username,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(username),
        subtitle: Text(content),
      ),
    );
  }
}
