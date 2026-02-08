import 'package:flutter/material.dart';
import 'chat_detail_screen.dart';

// ──────────────────────────────────────────────
// Dummy conversations – swap with backend later
// ──────────────────────────────────────────────
final List<Map<String, dynamic>> dummyConversations = [
  {
    'id': '1',
    'name': 'Rajesh Woodworks',
    'initials': 'RW',
    'lastMessage': 'I can start the shelf work on Monday. Does that work for you?',
    'time': '2 min ago',
    'unread': 2,
    'online': true,
    'category': 'Woodwork',
  },
  {
    'id': '2',
    'name': 'Sharma Plumbing Co.',
    'initials': 'SP',
    'lastMessage': 'The pipe material will cost around ₹3,500 extra.',
    'time': '15 min ago',
    'unread': 0,
    'online': true,
    'category': 'Plumbing',
  },
  {
    'id': '3',
    'name': 'Vivek Electricals',
    'initials': 'VE',
    'lastMessage': 'Sent you the wiring layout. Please check.',
    'time': '1 hr ago',
    'unread': 1,
    'online': false,
    'category': 'Electrical',
  },
  {
    'id': '4',
    'name': 'Dream Interiors',
    'initials': 'DI',
    'lastMessage': 'Here is the 3D render of your living room concept.',
    'time': '3 hrs ago',
    'unread': 0,
    'online': false,
    'category': 'Interior Design',
  },
  {
    'id': '5',
    'name': 'Kapoor Painters',
    'initials': 'KP',
    'lastMessage': 'We will arrive tomorrow at 10 AM for the site visit.',
    'time': 'Yesterday',
    'unread': 0,
    'online': false,
    'category': 'Painting',
  },
  {
    'id': '6',
    'name': 'AquaShield Waterproofing',
    'initials': 'AW',
    'lastMessage': 'Terrace coating warranty is 7 years. Sending quote now.',
    'time': 'Yesterday',
    'unread': 3,
    'online': true,
    'category': 'Waterproofing',
  },
  {
    'id': '7',
    'name': 'ModKitchen Studio',
    'initials': 'MK',
    'lastMessage': 'Your modular kitchen design is ready for review.',
    'time': '2 days ago',
    'unread': 0,
    'online': false,
    'category': 'Kitchen Remodel',
  },
];

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  String _searchQuery = '';

  List<Map<String, dynamic>> get _filtered {
    if (_searchQuery.isEmpty) return dummyConversations;
    return dummyConversations.where((c) {
      final name = (c['name'] as String).toLowerCase();
      final msg = (c['lastMessage'] as String).toLowerCase();
      final q = _searchQuery.toLowerCase();
      return name.contains(q) || msg.contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final conversations = _filtered;
    final unreadTotal = dummyConversations.fold<int>(
      0,
      (sum, c) => sum + (c['unread'] as int),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Messages',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            if (unreadTotal > 0) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '$unreadTotal',
                  style: const TextStyle(fontSize: 11, color: Colors.white),
                ),
              ),
            ],
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: Colors.grey.shade200, height: 1),
        ),
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              onChanged: (v) => setState(() => _searchQuery = v),
              decoration: InputDecoration(
                hintText: 'Search conversations',
                hintStyle: TextStyle(fontSize: 13, color: Colors.grey.shade500),
                prefixIcon: Icon(Icons.search, color: Colors.grey.shade500),
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),

          // Conversation list
          Expanded(
            child: conversations.isEmpty
                ? Center(
                    child: Text(
                      'No conversations found',
                      style: TextStyle(color: Colors.grey.shade500),
                    ),
                  )
                : ListView.separated(
                    itemCount: conversations.length,
                    separatorBuilder: (_, __) => Divider(
                      height: 1,
                      indent: 80,
                      color: Colors.grey.shade200,
                    ),
                    itemBuilder: (context, index) {
                      return _ConversationTile(
                        conversation: conversations[index],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────
// Conversation list tile
// ──────────────────────────────────────────────
class _ConversationTile extends StatelessWidget {
  final Map<String, dynamic> conversation;
  const _ConversationTile({required this.conversation});

  @override
  Widget build(BuildContext context) {
    final name = conversation['name'] as String;
    final initials = conversation['initials'] as String;
    final lastMsg = conversation['lastMessage'] as String;
    final time = conversation['time'] as String;
    final unread = conversation['unread'] as int;
    final online = conversation['online'] as bool;
    final category = conversation['category'] as String;

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ChatDetailScreen(conversation: conversation),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            // Avatar
            Stack(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: Colors.grey.shade200,
                  child: Text(
                    initials,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade700,
                    ),
                  ),
                ),
                if (online)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: Colors.green.shade400,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 12),

            // Name + message
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight:
                                unread > 0 ? FontWeight.w700 : FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      Text(
                        time,
                        style: TextStyle(
                          fontSize: 11,
                          color: unread > 0
                              ? Colors.black87
                              : Colors.grey.shade500,
                          fontWeight:
                              unread > 0 ? FontWeight.w600 : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  // Category tag
                  Text(
                    category,
                    style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          lastMsg,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            color: unread > 0
                                ? Colors.black87
                                : Colors.grey.shade600,
                          ),
                        ),
                      ),
                      if (unread > 0) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 7, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.black87,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '$unread',
                            style: const TextStyle(
                                fontSize: 11, color: Colors.white),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
