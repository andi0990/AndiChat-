import 'package:flutter/material.dart';

void main() => runApp(const AndiChatApp());

class AndiChatApp extends StatelessWidget {
  const AndiChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AndiChat',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF12001F),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFB026FF),
          secondary: Color(0xFFFF2E9E),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tab = 0;

  final pages = const [
    ChatsPage(),
    Center(child: Text('Status')),
    Center(child: Text('Communities')),
    Center(child: Text('Calls')),
    Center(child: Text('Profile and Settings')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AndiChat'),
        backgroundColor: const Color(0xFF1E0033),
      ),
      body: pages[tab],
      floatingActionButton: tab == 0
          ? FloatingActionButton(
              backgroundColor: const Color(0xFFB026FF),
              onPressed: () {},
              child: const Icon(Icons.chat_bubble_outline),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.chat), label: 'Chats'),
          NavigationDestination(
            icon: Icon(Icons.circle_outlined),
            label: 'Updates',
          ),
          NavigationDestination(icon: Icon(Icons.groups), label: 'Communities'),
          NavigationDestination(icon: Icon(Icons.call), label: 'Calls'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class ChatsPage extends StatelessWidget {
  const ChatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final chats = ['Andi AI', 'Message yourself', 'Family Group', 'Ummi', 'Friends'];

    return ListView.builder(
      itemCount: chats.length,
      itemBuilder: (_, i) => ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFB026FF),
          child: Text(chats[i][0]),
        ),
        title: Text(chats[i]),
        subtitle: Text(
          i == 0
              ? 'Hello! I am Andi AI. How can I help you today?'
              : 'Tap to chat',
        ),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ChatScreen(name: chats[i])),
        ),
      ),
    );
  }
}

class ChatScreen extends StatelessWidget {
  final String name;

  const ChatScreen({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        backgroundColor: const Color(0xFF1E0033),
      ),
      body: Column(
        children: [
          const Expanded(
            child: Center(child: Text('Messages will appear here.')),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Message',
                      prefixIcon: const Icon(Icons.emoji_emotions_outlined),
                      suffixIcon: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.attach_file),
                          SizedBox(width: 8),
                          Icon(Icons.camera_alt),
                        ],
                      ),
                      filled: true,
                      fillColor: const Color(0xFF2A0045),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FloatingActionButton.small(
                  backgroundColor: const Color(0xFFB026FF),
                  onPressed: () {},
                  child: const Icon(Icons.mic),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
