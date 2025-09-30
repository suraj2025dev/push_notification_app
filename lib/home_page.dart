import 'package:flutter/material.dart';
import 'package:push_notification_app/message_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: ElevatedButton(
          child: const Text('New Message'),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => MessagePage()),
            );
          },
        ),
      ),
    );
  }
}