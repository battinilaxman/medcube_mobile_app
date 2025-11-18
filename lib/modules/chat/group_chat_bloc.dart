// group_chat_bloc.dart
import 'package:stream_chat/stream_chat.dart';

class GroupChatBloc {
  final StreamChatClient client;

  GroupChatBloc(this.client);

  /// query all channels for current user
  /// we keep it generic, UI can decide which to show
  Stream<List<Channel>> getUserChannels() {
    final me = client.state.currentUser!.id;
    return client
        .queryChannels(
          filter: Filter.in_('members', [me]),
          state: true,
          watch: true,
          presence: true,
        )
        .map((channels) {
      channels.sort((a, b) {
        final aTime = a.lastMessageAt ?? a.createdAt ?? DateTime(0);
        final bTime = b.lastMessageAt ?? b.createdAt ?? DateTime(0);
        return bTime.compareTo(aTime);
      });
      return channels;
    });
  }
}
