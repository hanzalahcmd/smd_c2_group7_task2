import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WhatsApp',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF075E54),
        ),
        useMaterial3: true,
      ),
      home: const WhatsAppHomePage(),
    );
  }
}

class WhatsAppHomePage extends StatefulWidget {
  const WhatsAppHomePage({super.key});

  @override
  State<WhatsAppHomePage> createState() => _WhatsAppHomePageState();
}

class _WhatsAppHomePageState extends State<WhatsAppHomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> _chats = [
    {
      'name': 'John Doe',
      'message': 'Hey! How are you?',
      'time': '10:30 AM',
      'unread': 2,
      'avatar': 'J',
      'color': Colors.blue,
    },
    {
      'name': 'Jane Smith',
      'message': 'See you tomorrow!',
      'time': '9:15 AM',
      'unread': 0,
      'avatar': 'JS',
      'color': Colors.purple,
    },
    {
      'name': 'Mom',
      'message': 'Don\'t forget to call me',
      'time': 'Yesterday',
      'unread': 5,
      'avatar': 'M',
      'color': Colors.pink,
    },
    {
      'name': 'Work Group',
      'message': 'Alice: Meeting at 3 PM',
      'time': 'Yesterday',
      'unread': 12,
      'avatar': 'W',
      'color': Colors.teal,
    },
    {
      'name': 'Dad',
      'message': 'Ok, sounds good',
      'time': '2/1/26',
      'unread': 0,
      'avatar': 'D',
      'color': Colors.orange,
    },
    {
      'name': 'Sarah Johnson',
      'message': 'Thanks for your help!',
      'time': '2/1/26',
      'unread': 0,
      'avatar': 'SJ',
      'color': Colors.green,
    },
    {
      'name': 'Mike Wilson',
      'message': 'Let me know when you\'re free',
      'time': '1/31/26',
      'unread': 1,
      'avatar': 'MW',
      'color': Colors.red,
    },
    {
      'name': 'Family',
      'message': 'Dad: See you all on Sunday',
      'time': '1/31/26',
      'unread': 0,
      'avatar': 'F',
      'color': Colors.indigo,
    },
  ];

  final List<Map<String, dynamic>> _statuses = [
    {
      'name': 'My status',
      'time': 'Tap to add status update',
      'avatar': 'ME',
      'color': Colors.grey,
      'isOwn': true,
    },
    {
      'name': 'John Doe',
      'time': 'Today, 9:30 AM',
      'avatar': 'J',
      'color': Colors.blue,
      'isOwn': false,
    },
    {
      'name': 'Jane Smith',
      'time': 'Today, 8:15 AM',
      'avatar': 'JS',
      'color': Colors.purple,
      'isOwn': false,
    },
    {
      'name': 'Sarah Johnson',
      'time': 'Yesterday, 11:20 PM',
      'avatar': 'SJ',
      'color': Colors.green,
      'isOwn': false,
    },
  ];

  final List<Map<String, dynamic>> _calls = [
    {
      'name': 'John Doe',
      'time': 'Today, 10:30 AM',
      'avatar': 'J',
      'color': Colors.blue,
      'type': 'video',
      'incoming': true,
    },
    {
      'name': 'Mom',
      'time': 'Yesterday, 8:15 PM',
      'avatar': 'M',
      'color': Colors.pink,
      'type': 'audio',
      'incoming': false,
    },
    {
      'name': 'Dad',
      'time': 'February 1, 3:45 PM',
      'avatar': 'D',
      'color': Colors.orange,
      'type': 'audio',
      'incoming': true,
    },
    {
      'name': 'Jane Smith',
      'time': 'February 1, 11:20 AM',
      'avatar': 'JS',
      'color': Colors.purple,
      'type': 'video',
      'incoming': false,
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this, initialIndex: 0);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF075E54),
        title: const Text(
          'WhatsApp',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.camera_alt_outlined, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(text: 'CHATS'),
            Tab(text: 'STATUS'),
            Tab(text: 'CALLS'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildChatsTab(),
          _buildStatusTab(),
          _buildCallsTab(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF25D366),
        child: Icon(
          _tabController.index == 0
              ? Icons.message
              : _tabController.index == 1
                  ? Icons.camera_alt
                  : Icons.add_call,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildChatsTab() {
    return ListView.builder(
      itemCount: _chats.length,
      itemBuilder: (context, index) {
        final chat = _chats[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: chat['color'],
            child: Text(
              chat['avatar'],
              style: const TextStyle(color: Colors.white),
            ),
          ),
          title: Text(
            chat['name'],
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          subtitle: Text(
            chat['message'],
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.grey),
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                chat['time'],
                style: TextStyle(
                  fontSize: 12,
                  color: chat['unread'] > 0
                      ? const Color(0xFF25D366)
                      : Colors.grey,
                ),
              ),
              const SizedBox(height: 4),
              if (chat['unread'] > 0)
                CircleAvatar(
                  radius: 10,
                  backgroundColor: const Color(0xFF25D366),
                  child: Text(
                    chat['unread'].toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatusTab() {
    return ListView.builder(
      itemCount: _statuses.length,
      itemBuilder: (context, index) {
        final status = _statuses[index];
        return ListTile(
          leading: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: status['isOwn']
                        ? Colors.grey
                        : const Color(0xFF25D366),
                    width: 2,
                  ),
                ),
                child: CircleAvatar(
                  backgroundColor: status['color'],
                  radius: 24,
                  child: Text(
                    status['avatar'],
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),
              if (status['isOwn'])
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: CircleAvatar(
                    radius: 10,
                    backgroundColor: const Color(0xFF25D366),
                    child: const Icon(
                      Icons.add,
                      size: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),
          title: Text(
            status['name'],
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          subtitle: Text(
            status['time'],
            style: const TextStyle(color: Colors.grey, fontSize: 14),
          ),
        );
      },
    );
  }

  Widget _buildCallsTab() {
    return ListView.builder(
      itemCount: _calls.length,
      itemBuilder: (context, index) {
        final call = _calls[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: call['color'],
            child: Text(
              call['avatar'],
              style: const TextStyle(color: Colors.white),
            ),
          ),
          title: Text(
            call['name'],
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          subtitle: Row(
            children: [
              Icon(
                call['incoming']
                    ? Icons.call_received
                    : Icons.call_made,
                size: 16,
                color: call['incoming'] ? Colors.green : Colors.red,
              ),
              const SizedBox(width: 4),
              Text(
                call['time'],
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
          trailing: Icon(
            call['type'] == 'video'
                ? Icons.videocam
                : Icons.call,
            color: const Color(0xFF075E54),
          ),
        );
      },
    );
  }
}