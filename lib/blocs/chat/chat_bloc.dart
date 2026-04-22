import 'package:flutter_bloc/flutter_bloc.dart';
import 'chat_event.dart';
import 'chat_state.dart';
import '../../services/chat_service.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final ChatService service;

  ChatBloc(this.service) : super(const ChatState()) {
    on<LoadChat>((event, emit) async {
      await emit.forEach(
        service.getMessages(event.chatId),
        onData: (data) {
          return state.copyWith(messages: data);
        },
      );
    });

    on<SendMsg>((event, emit) async {
      await service.sendMessage(event.chatId, event.text, event.sender);
    });
  }
}
