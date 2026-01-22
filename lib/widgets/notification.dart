import 'package:flutter/material.dart';

class NotificationTile extends StatelessWidget {
  final String username;
  final String message;
  final String time;

  const NotificationTile({
    super.key,
    required this.username,
    required this.message,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(username),
      subtitle: Text(message),
      trailing: Text(time),
    );
  }
}
