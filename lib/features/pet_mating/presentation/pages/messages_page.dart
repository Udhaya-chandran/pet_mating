import 'package:flutter/material.dart';
import '../../../../core/widgets/shared_layout.dart';

class MessagesPage extends StatefulWidget {
  const MessagesPage({super.key});

  @override
  State<MessagesPage> createState() => _MessagesPageState();
}

class _MessagesPageState extends State<MessagesPage> {
  int _selectedThreadIndex = 0;
  String _activeTab = 'All';

  final List<Map<String, dynamic>> _threads = [
    {
      'name': 'Elena Vance',
      'snippet': 'The pedigree papers are ready f...',
      'time': '2M AGO',
      'avatar': 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?q=80&w=2070&auto=format&fit=crop',
      'isOnline': true,
      'unread': true,
      'title': 'ELITE GOLDEN RETRIEVER BREEDER',
      'company': 'Vance Heritage Kennels',
    },
    {
      'name': 'Marcus Thorne',
      'snippet': 'I\'ll send the updated health certific...',
      'time': '1H AGO',
      'avatar': 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?q=80&w=2070&auto=format&fit=crop',
      'isOnline': false,
      'unread': false,
      'title': 'K9 PERFORMANCE SPECIALIST',
      'company': 'Thorne Athletic Canines',
    },
    {
      'name': 'Sarah Chen',
      'snippet': 'Luna is doing great! She just finishe...',
      'time': 'YESTERDAY',
      'avatar': 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=2070&auto=format&fit=crop',
      'isOnline': false,
      'unread': false,
      'title': 'CANINE BEHAVIORIST',
      'company': 'Chen Heritage Border Collies',
    },
    {
      'name': 'Julian Pierce',
      'snippet': 'The champion lineage is confirme...',
      'time': 'MAR 12',
      'avatar': 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?q=80&w=2070&auto=format&fit=crop',
      'isOnline': true,
      'unread': false,
      'title': 'CHAMPION SIRE HANDLER',
      'company': 'Pierce Elite Pedigrees',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const TopNavBar(activeTab: 'Messages'),
      body: Row(
        children: [
          // 1. Sidebar (350px)
          _buildSidebar(),
          
          // 2. Chat Area (Expanded)
          const VerticalDivider(width: 1, thickness: 1, color: Color(0xFFF1F3F4)),
          Expanded(child: _buildChatArea()),
          
          // 3. Profile Detail (350px)
          const VerticalDivider(width: 1, thickness: 1, color: Color(0xFFF1F3F4)),
          _buildProfileDetail(),
        ],
      ),
    );
  }

  Widget _buildSidebar() {
    return Container(
      width: 350,
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Messages',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF191C1D),
                    letterSpacing: -0.5,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: const BoxDecoration(
                    color: Color(0xFF005DA7),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.edit, color: Colors.white, size: 20),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildTab('All', active: _activeTab == 'All'),
                  const SizedBox(width: 8),
                  _buildTab('Breeders', count: 7, active: _activeTab == 'Breeders'),
                  const SizedBox(width: 8),
                  _buildTab('Requests', count: 2, active: _activeTab == 'Requests'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),
          Expanded(
            child: ListView.builder(
              itemCount: _threads.length,
              itemBuilder: (context, index) {
                final thread = _threads[index];
                final isSelected = _selectedThreadIndex == index;
                return InkWell(
                  onTap: () => setState(() => _selectedThreadIndex = index),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                    decoration: BoxDecoration(
                      color: isSelected ? const Color(0xFFF0F3FF) : Colors.transparent,
                      border: isSelected 
                        ? const Border(left: BorderSide(color: Color(0xFF005DA7), width: 4))
                        : null,
                    ),
                    child: Row(
                      children: [
                        _buildUserAvatar(thread['avatar'], thread['isOnline'], radius: 28),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    thread['name'],
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 15,
                                      color: Color(0xFF191C1D),
                                    ),
                                  ),
                                  Text(
                                    thread['time'],
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.grey.shade500,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                thread['snippet'],
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: thread['unread'] ? FontWeight.bold : FontWeight.w500,
                                  color: thread['unread'] ? const Color(0xFF005DA7) : Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(String label, {int? count, bool active = false}) {
    return GestureDetector(
      onTap: () => setState(() => _activeTab = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: active ? const Color(0xFF005DA7) : const Color(0xFFF1F3F4),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                color: active ? Colors.white : Colors.grey.shade600,
                fontWeight: FontWeight.w800,
                fontSize: 12,
              ),
            ),
            if (count != null) ...[
              const SizedBox(width: 8),
              Text(
                '$count',
                style: TextStyle(
                  color: active ? Colors.white.withValues(alpha: 0.7) : Colors.grey.shade400,
                  fontWeight: FontWeight.w800,
                  fontSize: 12,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildChatArea() {
    final thread = _threads[_selectedThreadIndex];
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          // Chat Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
            child: Row(
              children: [
                _buildUserAvatar(thread['avatar'], thread['isOnline'], radius: 24),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      thread['name'],
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF191C1D),
                      ),
                    ),
                    Text(
                      thread['title'],
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF005DA7),
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                IconButton(icon: const Icon(Icons.phone, size: 24), color: const Color(0xFF1E3A8A), onPressed: () {}),
                IconButton(icon: const Icon(Icons.videocam, size: 24), color: const Color(0xFF1E3A8A), onPressed: () {}),
                IconButton(icon: const Icon(Icons.more_vert), color: const Color(0xFF1E3A8A), onPressed: () {}),
              ],
            ),
          ),
          const Divider(height: 1, thickness: 1, color: Color(0xFFF1F3F4)),
          // Messages List
          Expanded(
            child: Container(
              color: const Color(0xFFFAFBFF),
              child: ListView(
                padding: const EdgeInsets.all(40),
                children: [
                  Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      margin: const EdgeInsets.only(bottom: 40),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F3F4),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'TODAY',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                          color: Colors.grey,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),
                  _buildMessageBubble(
                    'Hi there! I\'ve attached the pedigree documentation for "King Arthur" as we discussed. He comes from a dual-champion lineage.',
                    isMe: false,
                    avatar: thread['avatar'],
                  ),
                  _buildAttachmentCard(
                    'https://images.unsplash.com/photo-1552053831-71594a27632d?q=80&w=1924&auto=format&fit=crop',
                    'PEDIGREE_ARTHUR_V3.PDF',
                    '2.4 MB • Champion Bloodline Verified',
                  ),
                  _buildMessageBubble(
                    'This looks incredible, Elena. The health clearances are exactly what I was looking for. Does he have any upcoming shows I could attend to see him in person?',
                    isMe: true,
                    time: '10:42 AM',
                  ),
                  _buildMessageBubble(
                    'Absolutely! He\'ll be at the National Specialty next month. I can arrange a private viewing for you before the ring events.',
                    isMe: false,
                    avatar: thread['avatar'],
                  ),
                  _buildTypingIndicator(thread['avatar']),
                ],
              ),
            ),
          ),
          // Input Area
          Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFF1F3F4))),
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.add_circle, color: Colors.grey),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Write a message to ${thread['name'].split(' ')[0]}...',
                            hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      const Icon(Icons.sentiment_satisfied_alt_outlined, color: Colors.grey),
                      const SizedBox(width: 16),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF005DA7),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        ),
                        child: const Text('Send >', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'END-TO-END ENCRYPTED CONCIERGE CHAT',
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
                    color: Colors.grey,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileDetail() {
    final thread = _threads[_selectedThreadIndex];
    return Container(
      width: 400,
      color: Colors.white,
      padding: const EdgeInsets.all(40),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'BREEDER PROFILE',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w900,
                color: Color(0xFF994700),
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 32),
            Center(
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    width: 160,
                    height: 160,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(32),
                      color: Colors.grey.shade100,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(32),
                      child: Image.network(
                        thread['avatar'],
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: Colors.blue.shade50,
                          child: Icon(Icons.person, color: Colors.blue.shade300, size: 64),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    child: const Icon(Icons.verified, color: Color(0xFF005DA7), size: 32),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Center(
              child: Column(
                children: [
                  Text(
                    thread['name'],
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Color(0xFF191C1D)),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    thread['company'],
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildBadge('AKC GOLD'),
                const SizedBox(width: 8),
                _buildBadge('98% MATCH'),
              ],
            ),
            const SizedBox(height: 48),
            const Text(
              'RECENT LITTER',
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Colors.grey, letterSpacing: 1),
            ),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
                border: Border(top: BorderSide(color: Colors.grey.shade100)),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                    child: Image.network(
                      'https://images.unsplash.com/photo-1552053831-71594a27632d?q=80&w=1924&auto=format&fit=crop',
                      height: 160,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        height: 160,
                        color: Colors.grey.shade100,
                        child: Icon(Icons.pets, color: Colors.grey.shade300, size: 48),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Spring "A" Litter',
                              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
                            ),
                            Text(
                              'Expected April 2024',
                              style: TextStyle(color: const Color(0xFF005DA7), fontSize: 11, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),
            const Text(
              'SHARED MEDIA',
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Colors.grey, letterSpacing: 1),
            ),
            const SizedBox(height: 16),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: [
                _buildMediaThumbnail('https://images.unsplash.com/photo-1537151608828-ea2b11777ee8?q=80&w=1988&auto=format&fit=crop'),
                _buildMediaThumbnail('https://images.unsplash.com/photo-1583511655857-d19b40a7a54e?q=80&w=2069&auto=format&fit=crop'),
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F3F4),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text(
                      '+12',
                      style: TextStyle(fontWeight: FontWeight.w900, color: Colors.grey, fontSize: 18),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMediaThumbnail(String url) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(
        url,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          color: Colors.grey.shade100,
          child: Icon(Icons.image_not_supported_outlined, color: Colors.grey.shade300),
        ),
      ),
    );
  }

  Widget _buildBadge(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F3F4),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 0.5),
      ),
    );
  }

  Widget _buildUserAvatar(String url, bool isOnline, {double radius = 24}) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        CircleAvatar(
          radius: radius,
          backgroundColor: Colors.blue.shade50,
          child: ClipOval(
            child: Image.network(
              url,
              width: radius * 2,
              height: radius * 2,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Icon(Icons.person, color: Colors.blue.shade300, size: radius),
            ),
          ),
        ),
        if (isOnline)
          Container(
            width: radius * 0.6,
            height: radius * 0.6,
            decoration: BoxDecoration(
              color: const Color(0xFF10B981),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
          ),
      ],
    );
  }

  Widget _buildMessageBubble(String text, {required bool isMe, String? avatar, String? time}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isMe && avatar != null) ...[
            _buildUserAvatar(avatar, true, radius: 14),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Column(
              crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  constraints: const BoxConstraints(maxWidth: 500),
                  decoration: BoxDecoration(
                    color: isMe ? const Color(0xFF3B82F6) : Colors.white,
                    borderRadius: BorderRadius.circular(20).copyWith(
                      bottomLeft: isMe ? const Radius.circular(20) : Radius.zero,
                      bottomRight: isMe ? Radius.zero : const Radius.circular(20),
                    ),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 10, offset: const Offset(0, 5))
                    ],
                  ),
                  child: Text(
                    text,
                    style: TextStyle(
                      color: isMe ? Colors.white : const Color(0xFF191C1D),
                      fontSize: 15,
                      height: 1.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                if (isMe && time != null) ...[
                  const SizedBox(height: 8),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(time, style: TextStyle(fontSize: 10, color: Colors.grey.shade500, fontWeight: FontWeight.w700)),
                      const SizedBox(width: 4),
                      const Icon(Icons.done_all, size: 14, color: Color(0xFF3B82F6)),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAttachmentCard(String imageUrl, String fileName, String sub) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24, left: 36),
      child: Container(
        width: 380,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(left: Radius.circular(20)),
              child: Image.network(
                imageUrl, 
                width: 80, height: 80, 
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 80, height: 80,
                  color: Colors.grey.shade100,
                  child: Icon(Icons.description, color: Colors.grey.shade300),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    fileName,
                    style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13, color: Color(0xFF005DA7)),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    sub,
                    style: TextStyle(fontSize: 10, color: Colors.grey.shade500, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
            const Icon(Icons.file_download_outlined, color: Colors.grey),
            const SizedBox(width: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildTypingIndicator(String avatar) {
    return Row(
      children: [
        _buildUserAvatar(avatar, true, radius: 14),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: List.generate(3, (index) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 2),
              width: 6, height: 6,
              decoration: BoxDecoration(color: Colors.grey.shade300, shape: BoxShape.circle),
            )),
          ),
        ),
      ],
    );
  }
}
