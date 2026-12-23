import 'package:flutter/material.dart';
import '../data/asset_catalog.dart';

const _ink = Color(0xFF17212B);
const _brand = Color(0xFF287C78);

class LiveRoomDemoScreen extends StatefulWidget {
  const LiveRoomDemoScreen({super.key});

  @override
  State<LiveRoomDemoScreen> createState() => _LiveRoomDemoScreenState();
}

class _LiveRoomDemoScreenState extends State<LiveRoomDemoScreen> {
  final _message = TextEditingController();
  final List<String> _comments = ['Welcome to the room!', 'Hello from the community 👋'];
  int _gifts = 0;
  int _likes = 0;
  bool _following = false;
  bool _guestOpen = true;
  bool _quietMode = false;

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  void _send() {
    final value = _message.text.trim();
    if (value.isEmpty) return;
    setState(() {
      _comments.add('You: ' + value);
      _message.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _ink,
      appBar: AppBar(
        backgroundColor: _ink,
        foregroundColor: Colors.white,
        title: const Text('LIVE ROOM · DEMO'),
        actions: [
          IconButton(
            tooltip: 'Room controls',
            onPressed: _controls,
            icon: const Icon(Icons.tune),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF486C70), Color(0xFF263A4B), Color(0xFF806A62)],
                      ),
                    ),
                    child: const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircleAvatar(
                            radius: 48,
                            backgroundColor: Color(0xFFD8E2E8),
                            child: Icon(Icons.person, size: 52, color: _ink),
                          ),
                          SizedBox(height: 12),
                          Text('LIVEVERSE creator', style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold)),
                          SizedBox(height: 5),
                          Text('Visual preview · no camera stream', style: TextStyle(color: Colors.white70, fontSize: 12)),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 12,
                    right: 12,
                    top: 10,
                    child: Row(
                      children: [
                        const CircleAvatar(
                          radius: 18,
                          backgroundColor: Color(0xFFD8E2E8),
                          child: Icon(Icons.person, color: _ink),
                        ),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Creator', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                              Text('VIP 5 · SUPPORT 32', style: TextStyle(color: Color(0xFFFFD88B), fontSize: 11)),
                            ],
                          ),
                        ),
                        OutlinedButton(
                          onPressed: () => setState(() => _following = !_following),
                          style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white70)),
                          child: Text(_following ? 'Following' : 'Follow'),
                        ),
                        const SizedBox(width: 5),
                        const Chip(label: Text('DEMO'), visualDensity: VisualDensity.compact),
                      ],
                    ),
                  ),
                  Positioned(
                    left: 12,
                    right: 82,
                    bottom: 12,
                    child: SizedBox(
                      height: 142,
                      child: ListView(
                        reverse: true,
                        children: _comments.reversed.map((comment) => Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: DecoratedBox(
                              decoration: BoxDecoration(color: Colors.black.withValues(alpha: .32), borderRadius: BorderRadius.circular(14)),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                                child: Text(comment, style: const TextStyle(color: Colors.white, fontSize: 12)),
                              ),
                            ),
                          ),
                        )).toList(),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 8,
                    bottom: 15,
                    child: Column(
                      children: [
                        IconButton.filledTonal(
                          onPressed: () => setState(() => _likes++),
                          icon: const Icon(Icons.favorite, color: Color(0xFFE98A91)),
                        ),
                        Text(_likes.toString(), style: const TextStyle(color: Colors.white)),
                        const SizedBox(height: 8),
                        IconButton.filledTonal(
                          onPressed: () => setState(() => _gifts++),
                          icon: const Icon(Icons.card_giftcard, color: Color(0xFFE9B96E)),
                        ),
                        Text('Gifts ' + _gifts.toString(), style: const TextStyle(color: Colors.white, fontSize: 11)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              color: const Color(0xFF202D38),
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 12),
              child: Column(
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (final gift in LiveverseAssetCatalog.gifts.take(5))
                          Padding(
                            padding: const EdgeInsets.only(right: 6),
                            child: ActionChip(
                              avatar: const Icon(Icons.card_giftcard, size: 16),
                              label: Text(gift.title),
                              onPressed: () => setState(() {
                                _gifts++;
                                _comments.add('You sent ' + gift.title + ' · demo');
                              }),
                            ),
                          ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _message,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            hintText: 'Write a comment…',
                            hintStyle: const TextStyle(color: Colors.white60),
                            filled: true,
                            fillColor: const Color(0xFF344451),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                          ),
                          onSubmitted: (_) => _send(),
                        ),
                      ),
                      IconButton(onPressed: _send, icon: const Icon(Icons.send, color: Colors.white)),
                      IconButton(
                        tooltip: 'Guest seat',
                        onPressed: () => setState(() => _guestOpen = !_guestOpen),
                        icon: Icon(_guestOpen ? Icons.people_alt : Icons.person_off, color: Colors.white),
                      ),
                    ],
                  ),
                  Text(
                    _guestOpen ? 'Guest requests open · demo' : 'Guest requests closed · demo',
                    style: const TextStyle(color: Colors.white60, fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _controls() {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, updateSheet) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Room controls · demo', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SwitchListTile(
                  title: const Text('Quiet mode'),
                  value: _quietMode,
                  onChanged: (value) {
                    setState(() => _quietMode = value);
                    updateSheet(() {});
                  },
                ),
                SwitchListTile(
                  title: const Text('Guest seats open'),
                  value: _guestOpen,
                  onChanged: (value) {
                    setState(() => _guestOpen = value);
                    updateSheet(() {});
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
