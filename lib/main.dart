import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class _AppColors {
  static const ink = Color(0xFF171717);
  static const mute = Color(0xFF888888);
  static const hairline = Color(0xFFEBEBEB);
  static const canvas = Color(0xFFFFFFFF);
  static const canvasSoft = Color(0xFFFAFAFA);
  static const canvasSoft2 = Color(0xFFF5F5F5);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chat',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: _AppColors.canvasSoft,
        dividerColor: _AppColors.hairline,
        colorScheme: const ColorScheme.light(
          primary: _AppColors.ink,
          surface: _AppColors.canvas,
          onSurface: _AppColors.ink,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: _AppColors.canvas,
          foregroundColor: _AppColors.ink,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: _AppColors.ink,
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.2,
          ),
        ),
      ),
      home: const ChatScreen(),
    );
  }
}

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {},
          tooltip: 'Menu',
          icon: const Icon(Icons.menu),
        ),
        title: const Text('Messages'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: CircleAvatar(
              radius: 16,
              backgroundColor: _AppColors.canvasSoft2,
              child: const Icon(Icons.person, size: 20, color: _AppColors.ink),
            ),
          ),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, thickness: 1, color: _AppColors.hairline),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                children: [
                  const _DayDivider('TODAY'),
                  const SizedBox(height: 16),
                  for (final message in _sampleConversation)
                    _ChatBubble(message: message),
                ],
              ),
            ),
            const _ComposerBar(),
          ],
        ),
      ),
    );
  }
}

class _Message {
  const _Message({
    required this.text,
    required this.isMe,
    required this.time,
  });

  final String text;
  final bool isMe;
  final String time;
}

const _sampleConversation = <_Message>[
  _Message(
    text: 'Kamusta Boi?',
    isMe: false,
    time: '9:41 AM',
  ),
  _Message(
    text: "Ayus lang Boi. ikaw?.",
    isMe: true,
    time: '9:42 AM',
  ),
  _Message(
    text: "Eto Boi nagpapahinga lang ako sa bahay.",
    isMe: false,
    time: '9:43 AM',
  ),
  _Message(
    text: 'ahh.',
    isMe: true,
    time: '9:44 AM',
  ),
  _Message(
    text: 'Boi may problema kase ako ngayun e. Pwede ba ako makahirap sayo ibalik kop rin sa katapusan.',
    isMe: false,
    time: '9:45 AM',
  ),
  _Message(
    text: 'walang problema boi. magkano ba?',
    isMe: true,
    time: '9:46 AM',
  ),
];

class _DayDivider extends StatelessWidget {
  const _DayDivider(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: _AppColors.canvasSoft2,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            letterSpacing: 1.2,
            color: _AppColors.mute,
          ),
        ),
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({required this.message});

  final _Message message;

  @override
  Widget build(BuildContext context) {
    final isMe = message.isMe;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment:
            isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Container(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.sizeOf(context).width * 0.75,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: isMe ? _AppColors.ink : _AppColors.canvas,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(12),
                topRight: const Radius.circular(12),
                bottomLeft: Radius.circular(isMe ? 12 : 4),
                bottomRight: Radius.circular(isMe ? 4 : 12),
              ),
              border: isMe ? null : Border.all(color: _AppColors.hairline),
            ),
            child: Text(
              message.text,
              style: TextStyle(
                fontSize: 14,
                height: 1.4,
                letterSpacing: -0.1,
                color: isMe ? Colors.white : _AppColors.ink,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            message.time,
            style: const TextStyle(
              fontSize: 11,
              color: _AppColors.mute,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}

class _ComposerBar extends StatelessWidget {
  const _ComposerBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      decoration: const BoxDecoration(
        color: _AppColors.canvas,
        border: Border(top: BorderSide(color: _AppColors.hairline)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: _AppColors.canvasSoft,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: _AppColors.hairline),
              ),
              child: const TextField(
                maxLines: 4,
                minLines: 1,
                style: TextStyle(fontSize: 14, color: _AppColors.ink),
                decoration: InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 12),
                  hintText: 'Message…',
                  hintStyle: TextStyle(color: _AppColors.mute, fontSize: 14),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 44,
            height: 44,
            child: Material(
              color: _AppColors.ink,
              shape: const CircleBorder(),
              child: IconButton(
                onPressed: () {},
                tooltip: 'Send',
                icon: const Icon(Icons.send, size: 18, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
