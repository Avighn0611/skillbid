import 'package:flutter/material.dart';

// ──────────────────────────────────────────────
// Dummy messages per conversation – swap with backend later
// ──────────────────────────────────────────────
final Map<String, List<Map<String, dynamic>>> dummyMessages = {
  '1': [
    {'text': 'Hi, I saw your bid for the wall shelf set.', 'isMe': true, 'time': '10:00 AM'},
    {'text': 'Yes! I can do the full set in teak wood. Very durable.', 'isMe': false, 'time': '10:02 AM'},
    {'text': 'What would be the timeline?', 'isMe': true, 'time': '10:03 AM'},
    {'text': 'Around 5–7 working days after measurements.', 'isMe': false, 'time': '10:05 AM'},
    {'text': 'Can you do a site visit this week?', 'isMe': true, 'time': '10:06 AM'},
    {'text': 'I can start the shelf work on Monday. Does that work for you?', 'isMe': false, 'time': '10:08 AM'},
  ],
  '2': [
    {'text': 'Hello, I need kitchen sink plumbing fixed.', 'isMe': true, 'time': '9:30 AM'},
    {'text': 'Sure. Can you share a photo of the current setup?', 'isMe': false, 'time': '9:32 AM'},
    {'text': 'Sent the photo. Check it.', 'isMe': true, 'time': '9:35 AM'},
    {'text': 'Got it. Looks like the drain pipe needs replacing.', 'isMe': false, 'time': '9:40 AM'},
    {'text': 'How much would that cost?', 'isMe': true, 'time': '9:41 AM'},
    {'text': 'The pipe material will cost around ₹3,500 extra.', 'isMe': false, 'time': '9:45 AM'},
  ],
  '3': [
    {'text': 'I need full wiring for 2 rooms.', 'isMe': true, 'time': 'Yesterday'},
    {'text': 'No problem. Do you need concealed or open wiring?', 'isMe': false, 'time': 'Yesterday'},
    {'text': 'Concealed. Also add 4 switchboards.', 'isMe': true, 'time': 'Yesterday'},
    {'text': 'Sent you the wiring layout. Please check.', 'isMe': false, 'time': 'Yesterday'},
  ],
  '4': [
    {'text': 'Hi, I want to redesign my living room.', 'isMe': true, 'time': 'Mon'},
    {'text': 'Great! What style are you going for? Modern, minimal, or traditional?', 'isMe': false, 'time': 'Mon'},
    {'text': 'Modern minimal. White and wood tones.', 'isMe': true, 'time': 'Mon'},
    {'text': 'Perfect. I will prepare a mood board first.', 'isMe': false, 'time': 'Mon'},
    {'text': 'Here is the 3D render of your living room concept.', 'isMe': false, 'time': 'Tue'},
  ],
  '5': [
    {'text': 'I need exterior painting for a 2-floor house.', 'isMe': true, 'time': 'Mon'},
    {'text': 'What type of paint? Weatherproof or regular?', 'isMe': false, 'time': 'Mon'},
    {'text': 'Weatherproof. Apex Ultima if possible.', 'isMe': true, 'time': 'Mon'},
    {'text': 'We will arrive tomorrow at 10 AM for the site visit.', 'isMe': false, 'time': 'Tue'},
  ],
  '6': [
    {'text': 'My terrace is leaking during rains.', 'isMe': true, 'time': 'Sun'},
    {'text': 'We can apply APP membrane + chemical coating. Very effective.', 'isMe': false, 'time': 'Sun'},
    {'text': 'How long does the coating last?', 'isMe': true, 'time': 'Sun'},
    {'text': 'Terrace coating warranty is 7 years. Sending quote now.', 'isMe': false, 'time': 'Mon'},
  ],
  '7': [
    {'text': 'I need a modular kitchen for my new flat.', 'isMe': true, 'time': 'Sat'},
    {'text': 'What size is the kitchen area? L-shaped or straight?', 'isMe': false, 'time': 'Sat'},
    {'text': 'L-shaped, around 8x10 ft.', 'isMe': true, 'time': 'Sat'},
    {'text': 'Your modular kitchen design is ready for review.', 'isMe': false, 'time': 'Sun'},
  ],
};

class ChatDetailScreen extends StatefulWidget {
  final Map<String, dynamic> conversation;

  const ChatDetailScreen({super.key, required this.conversation});

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final _msgCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();
  late List<Map<String, dynamic>> _messages;

  @override
  void initState() {
    super.initState();
    final id = widget.conversation['id'] as String;
    _messages = List.from(dummyMessages[id] ?? []);
  }

  @override
  void dispose() {
    _msgCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _msgCtrl.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add({'text': text, 'isMe': true, 'time': 'Now'});
    });
    _msgCtrl.clear();

    // Scroll to bottom
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(
          _scrollCtrl.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final name = widget.conversation['name'] as String;
    final initials = widget.conversation['initials'] as String;
    final online = widget.conversation['online'] as bool;
    final category = widget.conversation['category'] as String;

    return Scaffold(
      backgroundColor: Colors.grey.shade50,

      // ── AppBar ──
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        titleSpacing: 0,
        title: Row(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.grey.shade200,
                  child: Text(
                    initials,
                    style: TextStyle(
                      fontSize: 12,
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
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: Colors.green.shade400,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 1.5),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    online ? '$category · Online' : category,
                    style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.call_outlined, color: Colors.black87),
            onPressed: () {
              // TODO: call
            },
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.black87),
            onPressed: () {
              // TODO: menu
            },
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: Colors.grey.shade200, height: 1),
        ),
      ),

      // ── Messages + Input ──
      body: Column(
        children: [
          // Messages list
          Expanded(
            child: ListView.builder(
              controller: _scrollCtrl,
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                final isMe = msg['isMe'] as bool;
                final showTime = index == 0 ||
                    _messages[index - 1]['time'] != msg['time'];

                return Column(
                  children: [
                    if (showTime)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Text(
                          msg['time'] as String,
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ),
                    _MessageBubble(text: msg['text'] as String, isMe: isMe),
                  ],
                );
              },
            ),
          ),

          // Input bar
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey.shade200)),
            ),
            padding: EdgeInsets.fromLTRB(
              12,
              10,
              8,
              10 + MediaQuery.of(context).padding.bottom,
            ),
            child: Row(
              children: [
                // Attachment
                IconButton(
                  icon: Icon(Icons.attach_file, color: Colors.grey.shade600),
                  onPressed: () {
                    // TODO: attach file
                  },
                  constraints: const BoxConstraints(),
                  padding: const EdgeInsets.all(8),
                ),
                const SizedBox(width: 4),

                // Text input
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: TextField(
                      controller: _msgCtrl,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _sendMessage(),
                      style: const TextStyle(fontSize: 14),
                      decoration: InputDecoration(
                        hintText: 'Type a message...',
                        hintStyle: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade500,
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 4),

                // Send button
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.black87),
                  onPressed: _sendMessage,
                  constraints: const BoxConstraints(),
                  padding: const EdgeInsets.all(8),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────
// Message bubble
// ──────────────────────────────────────────────
class _MessageBubble extends StatelessWidget {
  final String text;
  final bool isMe;

  const _MessageBubble({required this.text, required this.isMe});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.72,
        ),
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isMe ? Colors.black87 : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isMe ? 16 : 4),
            bottomRight: Radius.circular(isMe ? 4 : 16),
          ),
          border: isMe ? null : Border.all(color: Colors.grey.shade300),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 14,
            color: isMe ? Colors.white : Colors.black87,
            height: 1.35,
          ),
        ),
      ),
    );
  }
}
