import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medcub/core/provider/locale_provider.dart';
import 'package:medcub/core/routes.dart';
import 'package:medcub/core/theme.dart';
import 'package:medcub/modules/service/chat_db_helper.dart';
import 'package:medcub/modules/splash/view/splash_view.dart';
import 'package:medcub/l10n/app_localizations.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

// INTERNET PROVIDER
import 'package:connectivity_plus/connectivity_plus.dart';

late StreamChatClient streamClient;

// ---------------- INTERNET PROVIDER ----------------
final connectivityProvider = StreamProvider<ConnectivityResult>((ref) {
  return Connectivity().onConnectivityChanged.map((event) => event.first);

});

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Init Local DB
  await ChatDBHelper.database;

  // Stream Chat Client
  final client = StreamChatClient('b67pax5b2wdq', logLevel: Level.INFO);

  // Connect user
  await client.connectUser(
    User(
      id: 'Akshit_123',
      name: 'Akshit',
      image: 'https://getstream.io/random_png?id=akshit_123',
      extraData: {'role': 'doctor'},
    ),
    'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ1c2VyX2lkIjoiY29vbC1zaGFkb3ctNyJ9.gkOlCRb1qgy4joHPaxFwPOdXcGvSPvp6QY0S4mpRkVo',
  );

  if (client.wsConnectionStatus != ConnectionStatus.connected) {
    await client.openConnection();
  }

  runApp(ProviderScope(child: MyApp(client: client)));
}

class MyApp extends ConsumerWidget {
  final StreamChatClient client;

  MyApp({super.key, required this.client});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLocale = ref.watch(localeProvider);

    return MaterialApp(
      title: 'MedCub',
      debugShowCheckedModeBanner: false,
      locale: currentLocale,
      supportedLocales: const [
        Locale('en'),
        Locale('fr'),
        Locale('es'),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      navigatorKey: NavigationService.navigatorKey,

      // ******** GLOBAL INTERNET LISTENER ********
      builder: (context, child) {
        return Consumer(
          builder: (context, ref, _) {
            final connectivity = ref.watch(connectivityProvider);

            // Still loading
            if (connectivity.isLoading) {
              return const SizedBox();
            }

            final status = connectivity.value;

            // 🚫 NO INTERNET — Show No Internet Screen
            if (status == ConnectivityResult.none) {
              return NoInternetScreen(
                onRetry: () {
                  // Trigger UI rebuild
                  ref.refresh(connectivityProvider);
                },
              );
            }

            // INTERNET AVAILABLE → Return app normally
            return StreamChat(
              client: client,
              streamChatThemeData: StreamChatThemeData.fromTheme(
                ThemeData.light(),
              ),
              child: child!,
            );
          },
        );
      },

      home: SplashView(client: client),
    );
  }
}



class NoInternetScreen extends StatelessWidget {
  final VoidCallback onRetry;

  const NoInternetScreen({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.wifi_off, size: 80, color: Colors.redAccent),
              const SizedBox(height: 20),

              Text(
                "No Internet Connection",
                style: ThemeConfig.black18medium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),

              Text(
                "Please check your network and try again.",
                style: ThemeConfig.black14light,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 14,
                  ),
                ),
                onPressed: onRetry,
                child: const Text(
                  "Retry",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}





// import 'package:flutter/material.dart';..
// import 'package:stream_chat/stream_chat.dart';

// Future<void> main() async {
//   /// Create a new instance of [StreamChatClient]
//   /// by passing the apikey obtained from your project dashboard.
//   final client = StreamChatClient(
//     'b67pax5b2wdq',
//     logLevel: Level.INFO,
//   );

//   /// Set the current user. In a production scenario, this should be done using
//   /// a backend to generate a user token using our server SDK.
//   final user = User(
//     id: 'cool-shadow-7',
//     name: 'Cool Shadow',
//     image: 'https://getstream.io/random_png/?id=cool-shadow-7&name=Cool+shadow',
//   );

//   await client.connectUser(
//     user,
//     '''eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ1c2VyX2lkIjoiY29vbC1zaGFkb3ctNyJ9.gkOlCRb1qgy4joHPaxFwPOdXcGvSPvp6QY0S4mpRkVo''',
//   );

//   /// Creates a channel using the type `messaging` and `godevs`.
//   final channel = client.channel(
//     'messaging',
//     id: 'godevs',
//     extraData: {
//       'name': 'Go Devs',
//     },
//   );

//   /// `.watch()` is used to create and listen to the channel for updates.
//   await channel.watch();

//   runApp(
//     StreamExample(
//       client: client,
//       channel: channel,
//     ),
//   );
// }

// /// Example using Stream's Low Level Dart client.
// class StreamExample extends StatelessWidget {
//   const StreamExample({
//     super.key,
//     required this.client,
//     required this.channel,
//   });

//   final StreamChatClient client;
//   final Channel channel;

//   @override
//   Widget build(BuildContext context) => MaterialApp(
//         title: 'Stream Chat Dart Example',
//         home: HomeScreen(channel: channel),
//       );
// }

// /// Main screen displaying channel messages.
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({
//     super.key,
//     required this.channel,
//   });

//   final Channel channel;

//   @override
//   Widget build(BuildContext context) {
//     final messages = channel.state!.messagesStream;
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Channel: ${channel.id}'),
//       ),
//       body: SafeArea(
//         child: StreamBuilder<List<Message>?>(
//           stream: messages,
//           builder: (context, snapshot) {
//             if (snapshot.hasData && snapshot.data != null) {
//               return MessageView(
//                 messages: snapshot.data!.reversed.toList(),
//                 channel: channel,
//               );
//             } else if (snapshot.hasError) {
//               return const Center(
//                 child: Text('Error loading messages. Please check logs.'),
//               );
//             }
//             return const Center(
//               child: SizedBox(
//                 width: 100,
//                 height: 100,
//                 child: CircularProgressIndicator(),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

// /// UI for displaying messages and sending new ones.
// class MessageView extends StatefulWidget {
//   const MessageView({
//     super.key,
//     required this.messages,
//     required this.channel,
//   });

//   final List<Message> messages;
//   final Channel channel;

//   @override
//   State<MessageView> createState() => _MessageViewState();
// }

// class _MessageViewState extends State<MessageView> {
//   late final TextEditingController _controller;
//   late final ScrollController _scrollController;

//   @override
//   void initState() {
//     super.initState();
//     _controller = TextEditingController();
//     _scrollController = ScrollController();
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     _scrollController.dispose();
//     super.dispose();
//   }

//   void _updateList() {
//     _scrollController.animateTo(
//       0,
//       duration: const Duration(milliseconds: 200),
//       curve: Curves.easeOut,
//     );
//   }

//   Future<void> _sendMessage() async {
//     if (_controller.text.trim().isEmpty) return;

//     final message = Message(text: _controller.text.trim());
//     await widget.channel.sendMessage(message);

//     _controller.clear();
//     _updateList();
//   }

//   @override
//   Widget build(BuildContext context) => Column(
//         children: [
//           Expanded(
//             child: ListView.builder(
//               controller: _scrollController,
//               itemCount: widget.messages.length,
//               reverse: true,
//               itemBuilder: (context, index) {
//                 final message = widget.messages[index];
//                 final isCurrentUser =
//                     message.user?.id == widget.channel.client.state.currentUser?.id;

//                 return Align(
//                   alignment: isCurrentUser
//                       ? Alignment.centerRight
//                       : Alignment.centerLeft,
//                   child: Container(
//                     margin: const EdgeInsets.all(8),
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 12,
//                       vertical: 8,
//                     ),
//                     decoration: BoxDecoration(
//                       color: isCurrentUser ? Colors.blue : Colors.grey[300],
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Text(
//                       message.text ?? '',
//                       style: TextStyle(
//                         color: isCurrentUser ? Colors.white : Colors.black,
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: _controller,
//                     decoration: const InputDecoration(
//                       hintText: 'Enter your message',
//                       border: OutlineInputBorder(),
//                     ),
//                     onSubmitted: (_) => _sendMessage(),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Material(
//                   type: MaterialType.circle,
//                   color: Colors.blue,
//                   clipBehavior: Clip.hardEdge,
//                   child: InkWell(
//                     onTap: _sendMessage,
//                     child: const Padding(
//                       padding: EdgeInsets.all(12),
//                       child: Icon(
//                         Icons.send,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       );
// }



// import 'package:flutter/material.dart';
// import 'package:stream_chat/stream_chat.dart';

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   // Initialize Stream Chat Client (replace with your API key)
//   final client = StreamChatClient(
//     'b67pax5b2wdq', // Your Stream Chat API Key
//     logLevel: Level.INFO,
//   );

//   // Connect a user — use a real token from Stream dashboard or backend
//   final user = User(
//     id: 'cool-shadow-7',
//     name: 'Cool Shadow',
//     image: 'https://getstream.io/random_png/?id=cool-shadow-7&name=Cool+shadow',
//   );

//   await client.connectUser(
//     user,
//     '''eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ1c2VyX2lkIjoiY29vbC1zaGFkb3ctNyJ9.gkOlCRb1qgy4joHPaxFwPOdXcGvSPvp6QY0S4mpRkVo''',
//   );
//   // Create or join a channel
//     final channel = client.channel(
//     'messaging',
//     id: 'godevs',
//     extraData: {
//       'name': 'Go Devs',
//     },
//   );

//   /// `.watch()` is used to create and listen to the channel for updates.
//   await channel.watch();

//   runApp(
//     StreamExample(
//       client: client,
//       channel: channel,
//     ),
//   );
// }

// class StreamExample extends StatelessWidget {
//   final StreamChatClient client;
//   final Channel channel;

//   const StreamExample({
//     super.key,
//     required this.client,
//     required this.channel,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Stream Chat Example',
//       theme: ThemeData(primarySwatch: Colors.blue),
//       home: HomeScreen(channel: channel),
//     );
//   }
// }

// class HomeScreen extends StatelessWidget {
//   final Channel channel;
//   const HomeScreen({super.key, required this.channel});

//   @override
//   Widget build(BuildContext context) {
//     final messages = channel.state!.messagesStream;

//     return Scaffold(
//       appBar: AppBar(title: Text('Channel: ${channel.id}')),
//       body: SafeArea(
//         child: StreamBuilder<List<Message>?>(
//           stream: messages,
//           builder: (context, snapshot) {
//             if (snapshot.hasData && snapshot.data != null) {
//               return MessageView(
//                 messages: snapshot.data!.reversed.toList(),
//                 channel: channel,
//               );
//             } else if (snapshot.hasError) {
//               return const Center(
//                 child: Text('Error loading messages'),
//               );
//             }
//             return const Center(child: CircularProgressIndicator());
//           },
//         ),
//       ),
//     );
//   }
// }

// class MessageView extends StatefulWidget {
//   final List<Message> messages;
//   final Channel channel;

//   const MessageView({
//     super.key,
//     required this.messages,
//     required this.channel,
//   });

//   @override
//   State<MessageView> createState() => _MessageViewState();
// }

// class _MessageViewState extends State<MessageView> {
//   late final TextEditingController _controller;
//   late final ScrollController _scrollController;

//   List<Message> get _messages => widget.messages;

//   @override
//   void initState() {
//     super.initState();
//     _controller = TextEditingController();
//     _scrollController = ScrollController();
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     _scrollController.dispose();
//     super.dispose();
//   }

//   void _scrollToTop() {
//     _scrollController.animateTo(
//       0,
//       duration: const Duration(milliseconds: 200),
//       curve: Curves.easeOut,
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Expanded(
//           child: ListView.builder(
//             controller: _scrollController,
//             itemCount: _messages.length,
//             reverse: true,
//             itemBuilder: (context, index) {
//               final msg = _messages[index];
//               final isMine = msg.user?.id == widget.channel.client.uid;

//               return Align(
//                 alignment:
//                     isMine ? Alignment.centerRight : Alignment.centerLeft,
//                 child: Container(
//                   margin:
//                       const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
//                   padding:
//                       const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
//                   decoration: BoxDecoration(
//                     color: isMine ? Colors.blue[200] : Colors.grey[300],
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Text(msg.text ?? ''),
//                 ),
//               );
//             },
//           ),
//         ),
//         Padding(
//           padding: const EdgeInsets.all(8),
//           child: Row(
//             children: [
//               Expanded(
//                 child: TextField(
//                   controller: _controller,
//                   decoration: const InputDecoration(
//                     hintText: 'Enter your message',
//                     border: OutlineInputBorder(),
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 8),
//               FloatingActionButton(
//                 mini: true,
//                 onPressed: () async {
//                   if (_controller.text.trim().isEmpty) return;

//                   await widget.channel.sendMessage(
//                     Message(text: _controller.text.trim()),
//                   );
//                   _controller.clear();
//                   _scrollToTop();
//                 },
//                 child: const Icon(Icons.send),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

// extension on StreamChatClient {
//   String get uid => state.currentUser?.id ?? '';
// }

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:medcub/modules/chat/chat_list_screen.dart';
// import 'package:stream_chat/stream_chat.dart';
// import 'package:collection/collection.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   // Initialize Stream client
//   final client = StreamChatClient(
//     'b67pax5b2wdq', // your API key
//     logLevel: Level.INFO,
//   );

//   // Connect user
//   await client.connectUser(
//     User(
//       id: 'akshit_123',
//       name: 'Akshit',
//       image: 'https://getstream.io/random_png/?id=akshit_123&name=Akshit',
//     ),
//     // Temporary test token (replace with your backend-generated token)
//     '''eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ1c2VyX2lkIjoiY29vbC1zaGFkb3ctNyJ9.gkOlCRb1qgy4joHPaxFwPOdXcGvSPvp6QY0S4mpRkVo''',
//   );

//   runApp(MyApp(client: client));
// }

// class MyApp extends StatelessWidget {
//   final StreamChatClient client;
//   const MyApp({super.key, required this.client});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Group Chat Demo',
//       debugShowCheckedModeBanner: false,
//       home: ChannelListScreen(client: client),
//     );
//   }
// }

