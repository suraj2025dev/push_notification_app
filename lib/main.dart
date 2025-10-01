import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Push Notification App')),
        body: const Center(child: TokenWidget()),
      ),
    );
  }
}

class TokenWidget extends StatefulWidget {
  const TokenWidget({super.key});

  @override
  State<TokenWidget> createState() => _TokenWidgetState();
}

class _TokenWidgetState extends State<TokenWidget> {
  String? _token;

  @override
  void initState() {
    super.initState();
    _fetchToken();
  }

  Future<void> _fetchToken() async {
    String? token = await FirebaseMessaging.instance.getToken();
    if (token == null) return;

    setState(() {
      _token = token;
    });

    final response = await http.post(
      Uri.parse("http://10.0.2.2:5286/api/devices/register"),
      headers: {
        'Content-Type': 'application/json'
      },
      body: '{"token": "$token"}',
    );

    print("Server response: ${response.body}");
  }

  @override
  Widget build(BuildContext context) {
    return Text(_token ?? 'Fetching token...');
  }
}
