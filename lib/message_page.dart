import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:push_notification_app/notification_service.dart';

class MessagePage extends StatefulWidget {
  const MessagePage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  State<MessagePage> createState() => _MessagePageState();
}

class _MessagePageState extends State<MessagePage> {
  final _titleController = TextEditingController(text: 'Hello');
  final _bodyController = TextEditingController(
    text: 'This is a test message.',
  );
  bool _sending = false;
  
  final String cloudFunctionUrl =
      "https://us-central1-your-project-id.cloudfunctions.net/sendNotification";

  Future<void> _sendViaCloudFunction() async {
    setState(() => _sending = true);

    try {
      final token = await NotificationService().getDeviceToken();

      if (token == null) throw 'No FCM token (device not registered)';

      final response = await http.post(
        Uri.parse(cloudFunctionUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'token': token,
          'title': _titleController.text,
          'body': _bodyController.text,
        }),
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Notification sent successfully!')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Failed to send notification: ${response.body}',
            ),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      setState(() => _sending = false);
    }
  }

  Future<void> _sendLocally() async {
    await NotificationService().showLocalNotification(
      title: _titleController.text,
      body: _bodyController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Message')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _bodyController,
              decoration: InputDecoration(
                labelText: 'Body',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            Row(children: [
              Expanded(child: ElevatedButton(
                onPressed: _sending ? null : _sendViaCloudFunction
              , child: _sending ? const CircularProgressIndicator(color: Colors.white)
              : const Text('Send (via Firebase)')),
              )
            ],),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: OutlinedButton(onPressed: _sendLocally,
                child: const Text('Send Locally (dev only)')),)
              ],)
          ],
        ),
      ),
    );
  }
}
