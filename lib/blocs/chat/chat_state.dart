import 'package:equatable/equatable.dart';

class ChatState extends Equatable {
  final List<Map<String, dynamic>> messages;

  const ChatState({this.messages = const []});

  ChatState copyWith({List<Map<String, dynamic>>? messages}) {
    return ChatState(messages: messages ?? this.messages);
  }

  @override
  List<Object> get props => [messages];
}
