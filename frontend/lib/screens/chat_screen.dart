import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:vsahha/widgets/message_bubble.dart' show MessageBubble;

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  List messages = [];
  TextEditingController controller = TextEditingController();
  ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Message de bienvenue
    messages.add({
      "text": "👋 Hello — مرحبا — Bonjour\nChoose language and type symptoms",
      "me": false
    });
  }

  Future<void> send() async {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    setState(() => messages.add({"text": text, "me": true}));

    try {
      var res = await http
          .post(
            Uri.parse("http://10.0.2.2:3000/chat"), // localhost pour émulateur
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({"message": text}),
          )
          .timeout(const Duration(seconds: 10)); // Timeout pour éviter freeze

      if (res.statusCode == 200) {
        var data = jsonDecode(res.body);
        setState(() => messages.add({"text": data["reply"], "me": false}));
      } else {
        setState(() => messages.add({
              "text": "Server error: ${res.statusCode}",
              "me": false
            }));
      }
    } catch (e) {
      setState(() => messages.add({"text": "Network error: $e", "me": false}));
    }

    controller.clear();

    // Scrolling automatique après build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Medical AI")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              itemCount: messages.length,
              itemBuilder: (ctx, index) {
                final m = messages[index];
                return MessageBubble(
                  text: m["text"],
                  isMe: m["me"],
                );
              },
            ),
          ),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: const InputDecoration(
                    hintText: "Type message...",
                    contentPadding: EdgeInsets.all(12),
                  ),
                  onSubmitted: (_) => send(),
                ),
              ),
              IconButton(icon: const Icon(Icons.send), onPressed: send)
            ],
          )
        ],
      ),
    );
  }
}