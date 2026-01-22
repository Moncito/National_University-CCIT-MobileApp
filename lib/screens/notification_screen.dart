import 'package:flutter/material.dart';
import '../widgets/notification.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NotificationTile(
          username: 'System',
          message: 'Your account is active',
          time: 'Just now',
        ),
      ],
    );
  }
}
