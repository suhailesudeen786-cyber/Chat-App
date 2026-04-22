abstract class ChatEvent {}

class LoadChat extends ChatEvent {
  final String chatId;
  LoadChat(this.chatId);
}

class SendMsg extends ChatEvent {
  final String chatId, text, sender;
  SendMsg(this.chatId, this.text, this.sender);
}
