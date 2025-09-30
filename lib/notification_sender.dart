import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class NotificationSenderPage extends StatefulWidget {
  final String token;

  NotificationSenderPage({required this.token});
  
  @override
  _NotificationSenderPageState createState() => _NotificationSenderPageState();
}

class _NotificationSenderPageState extends State<NotificationSenderPage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _bodyController = TextEditingController();

  final String serverKey = "_server_key";

  Future<void> sendPushNotification(String title, String body) async {
    final postUrl = Uri.parse('https://fcm.googleapis.com/fcm/send');

    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'key=$serverKey',
    };

    final payload = {
      'to': widget.token,
      'notification': {
        'title': title,
        'body': body,
        'sound': 'default'
      },
      'priority': 'high',
      'data': {
        'click_action': 'FLUTTER_NOTIFICATION_CLICK',
        'status': 'done'
      }
    };

    final response = await http.post(
      postUrl,
      headers: headers,
      body: json.encode(payload),
    );

    if (response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Push Notification Sent')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to send Push Notification')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Send Push Notification'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(labelText: 'Title', border: OutlineInputBorder()),
            ),
            SizedBox(height: 16),
            TextField(
              controller: _bodyController,
              decoration: InputDecoration(labelText: 'Body', border: OutlineInputBorder()),
            ),
            SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                final title = _titleController.text.trim();
                final body = _bodyController.text.trim();

                if(title.isNotEmpty && body.isNotEmpty) {
                  sendPushNotification(title, body);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Title and Body are required.')),
                  );
                }
              },
              child: Text('Send Notification'),
            ),
          ],
        ),
      ),
    );
  }
}