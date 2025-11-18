// chat_service.dart
import 'package:stream_chat/stream_chat.dart';

class ChatService {
  final StreamChatClient client;

  ChatService(this.client);

  /// connect a user with role
  Future<void> connectUser({
    required String userId,
    required String userName,
    required String token,
    required String role,
  }) async {
    await client.connectUser(
      User(
        id: userId,
        name: userName,
        image: 'https://getstream.io/random_png/?id=$userId&name=$userName',
        extraData:{
          'role': role,
        },
      ),
      token,
    );
  }

  /// 1-to-1 chat with another user
  /// makes sure both users exist then creates/returns the channel
  Future<Channel> createDirectChat(String otherUserId) async {
    final me = client.state.currentUser!;
    // make sure the other user exists in Stream
    await client.updateUsers([
      User(
        id: otherUserId,
        name: otherUserId,
        image: 'https://getstream.io/random_png/?id=$otherUserId',
      ),
    ]);

    final channel = client.channel(
      'messaging',
      extraData: {
        'members': [me.id, otherUserId],
        'isGroup': false,
      },
    );

    await channel.watch();
    return channel;
  }

  /// create a group restricted to a certain role
  /// e.g. allowedRoles: ['doctor'] => only doctors you add as members will see it
  Future<Channel> createRoleBasedGroup({
    required String groupName,
    required List<String> memberIds,
    required List<String> allowedRoles,
    String? imageUrl,
  }) async {
    final me = client.state.currentUser!;
    final allMembers = {...memberIds, me.id}.toList();

    // ensure all users exist
    await client.updateUsers(
      allMembers.map((id) {
        return User(
          id: id,
          name: id,
          image: 'https://getstream.io/random_png/?id=$id',
        );
      }).toList(),
    );

    final channelId = 'group_${DateTime.now().millisecondsSinceEpoch}';
    final channel = client.channel(
      'messaging',
      id: channelId,
      extraData: {
        'name': groupName,
        'members': allMembers,
        'isGroup': true,
        // 👇 THIS is what makes it “role-based”
        'allowed_roles': allowedRoles,
        'image': imageUrl ?? 'https://getstream.io/random_png/?id=$channelId',
      },
    );
    await channel.create();
    await channel.watch();
    return channel;
  }

  /// get channels where current user is a member
  Stream<List<Channel>> getMyChannels() {
    final me = client.state.currentUser!;
    return client
        .queryChannels(
          filter: Filter.in_('members', [me.id]),
          state: true,
          watch: true,
          presence: true,
        )
        .map((channels) {
      // sort by last message
      channels.sort((a, b) {
        final aTime = a.lastMessageAt ?? a.createdAt ?? DateTime(0);
        final bTime = b.lastMessageAt ?? b.createdAt ?? DateTime(0);
        return bTime.compareTo(aTime);
      });
      return channels;
    });
  }
}
