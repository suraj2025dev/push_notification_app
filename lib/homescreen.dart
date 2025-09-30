import 'package:flutter/material.dart';
import 'package:push_notification_app/notification_sender.dart';

class HomeScreen extends StatelessWidget {
  final String token;

  const HomeScreen({Key? key, required this.token}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Push Notification App')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Token:"),
            SelectableText(token),
            SizedBox(height:20),
            ElevatedButton(onPressed: () {
              Navigator.push(
                context, 
                MaterialPageRoute(
                  builder: (context) => NotificationSenderPage(token: token)));
            }, child: Text("Go to Notification Sender"))
          ],
        ),
      ),
    );
  }
}