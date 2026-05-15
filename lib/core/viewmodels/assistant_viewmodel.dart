import 'package:flutter/foundation.dart';

class ChatMessage {
  final String text;
  final bool isUser;

  const ChatMessage({required this.text, required this.isUser});
}

class AssistantViewModel extends ChangeNotifier {
  final List<ChatMessage> _messages = [];
  String _inputText = '';

  List<ChatMessage> get messages => _messages;
  String get inputText => _inputText;
  bool get hasInput => _inputText.trim().isNotEmpty;

  void updateInput(String text) {
    _inputText = text;
    notifyListeners();
  }

  void sendMessage() {
    final text = _inputText.trim();
    if (text.isEmpty) return;
    _messages.add(ChatMessage(text: text, isUser: true));
    _inputText = '';
    notifyListeners();
  }

  void clearInput() {
    _inputText = '';
    notifyListeners();
  }
}
