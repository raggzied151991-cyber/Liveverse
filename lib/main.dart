import 'package:flutter/material.dart';

void main() {
  runApp(const LiveverseApp());
}

const Color ink = Color(0xFF17212B);
const Color muted = Color(0xFF718096);
const Color canvas = Color(0xFFF5F7F8);
const Color brand = Color(0xFF287C78);
const Color accent = Color(0xFFE9B96E);

class LiveverseApp extends StatelessWidget {
  const LiveverseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LIVEVERSE',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: canvas,
        colorScheme: ColorScheme.fromSeed(seedColor: brand),
        fontFamily: 'Roboto',
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;

  final pages = const [
    DiscoverScreen(),
    FollowingScreen(),
    CreateScreen(),
    InboxScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: pages[index]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (value) => setState(() => index = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore), label: 'Discover'),
          NavigationDestination(icon: Icon(Icons.favorite_border), selectedIcon: Icon(Icons.favorite), label: 'Following'),
          NavigationDestination(icon: Icon(Icons.add_circle_outline), selectedIcon: Icon(Icons.add_circle), label: 'Create'),
          NavigationDestination(icon: Icon(Icons.notifications_none), selectedIcon: Icon(Icons.notifications), label: 'Inbox'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
            child: Row(
              children: [
                const Text('LIVEVERSE', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900, letterSpacing: 1.2, color: ink)),
                const Spacer(),
                IconButton(onPressed: () {}, icon: const Icon(Icons.search, color: ink)),
                IconButton(onPressed: () {}, icon: const Icon(Icons.tune, color: ink)),
              ],
            ),
          ),
        ),
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text('Live now', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: ink)),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 112,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              scrollDirection: Axis.horizontal,
              children: const [
                LiveAvatar(name: 'Your live', color: Color(0xFFCBD5E0), isOwn: true),
                LiveAvatar(name: 'Maya', color: Color(0xFFE8C7B8)),
                LiveAvatar(name: 'Adam', color: Color(0xFFB9C9D8)),
                LiveAvatar(name: 'Lina', color: Color(0xFFD8C9E8)),
                LiveAvatar(name: 'Youssef', color: Color(0xFFC6D8C6)),
              ],
            ),
          ),
        ),
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(20, 8, 20, 12),
            child: Row(
              children: [
                Text('Recommended rooms', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: ink)),
                Spacer(),
                Text('See all', style: TextStyle(color: brand, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              const RoomTile(name: 'Maya • Music & chat', topic: 'Good vibes and live requests', viewers: '1.2K', tint: Color(0xFFEADBD2), tag: 'MUSIC'),
              const RoomTile(name: 'Adam • Daily talk', topic: 'Meet people from around the world', viewers: '846', tint: Color(0xFFD8E2E8), tag: 'TALK'),
              const RoomTile(name: 'Lina • Art corner', topic: 'Drawing, creativity and community', viewers: '532', tint: Color(0xFFE2DCEC), tag: 'ART'),
            ]),
          ),
        ),
      ],
    );
  }
}

class LiveAvatar extends StatelessWidget {
  final String name;
  final Color color;
  final bool isOwn;
  const LiveAvatar({super.key, required this.name, required this.color, this.isOwn = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: isOwn ? Colors.black12 : brand, width: 2)),
            child: CircleAvatar(radius: 29, backgroundColor: color, child: Icon(isOwn ? Icons.add : Icons.person, color: ink, size: 27)),
          ),
          const SizedBox(height: 6),
          Text(name, style: const TextStyle(fontSize: 12, color: ink)),
        ],
      ),
    );
  }
}

class RoomTile extends StatelessWidget {
  final String name, topic, viewers, tag;
  final Color tint;
  const RoomTile({super.key, required this.name, required this.topic, required this.viewers, required this.tint, required this.tag});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 156,
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(color: tint, borderRadius: BorderRadius.circular(22)),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(right: -18, bottom: -38, child: Icon(Icons.person, size: 190, color: Colors.white.withValues(alpha: .48))),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5), decoration: BoxDecoration(color: Colors.white.withValues(alpha: .8), borderRadius: BorderRadius.circular(20)), child: Text(tag, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: brand))),
              const Spacer(),
              Text(name, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: ink)),
              const SizedBox(height: 3),
              Text(topic, style: const TextStyle(fontSize: 12, color: ink)),
              const SizedBox(height: 7),
              Row(children: [const Icon(Icons.visibility, size: 14, color: ink), const SizedBox(width: 4), Text(viewers, style: const TextStyle(fontSize: 12, color: ink)), const SizedBox(width: 10), const Icon(Icons.circle, size: 7, color: Color(0xFFCE5B55)), const SizedBox(width: 4), const Text('LIVE', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: ink))]),
            ]),
          ),
        ],
      ),
    );
  }
}

class FollowingScreen extends StatelessWidget {
  const FollowingScreen({super.key});
  @override
  Widget build(BuildContext context) => const EmptyState(icon: Icons.favorite_outline, title: 'Your following feed', subtitle: 'Live rooms and posts from creators you follow will appear here.');
}

class CreateScreen extends StatelessWidget {
  const CreateScreen({super.key});
  @override
  Widget build(BuildContext context) => const EmptyState(icon: Icons.videocam_outlined, title: 'Create on LIVEVERSE', subtitle: 'Your live studio will be added after the streaming and safety services are connected.');
}

class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});
  @override
  Widget build(BuildContext context) => const EmptyState(icon: Icons.notifications_none, title: 'Inbox', subtitle: 'Your messages and notifications will appear here.');
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Container(
          height: 176,
          decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFFB9D2CE), Color(0xFFE7DCCB)], begin: Alignment.topLeft, end: Alignment.bottomRight)),
          child: const Align(alignment: Alignment.topRight, child: Padding(padding: EdgeInsets.all(16), child: Icon(Icons.settings_outlined, color: ink))),
        ),
        Transform.translate(
          offset: const Offset(0, -42),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const CircleAvatar(radius: 48, backgroundColor: Colors.white, child: CircleAvatar(radius: 44, backgroundColor: Color(0xFFD8E2E8), child: Icon(Icons.person, size: 48, color: ink))),
              const SizedBox(height: 10),
              const Text('Your LIVEVERSE profile', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: ink)),
              const SizedBox(height: 4),
              const Text('@your_username', style: TextStyle(color: muted)),
              const SizedBox(height: 14),
              const Row(children: [
                ProfileStat(value: '0', label: 'Following'),
                SizedBox(width: 26),
                ProfileStat(value: '0', label: 'Followers'),
                SizedBox(width: 26),
                ProfileStat(value: '0', label: 'Likes'),
              ]),
              const SizedBox(height: 18),
              const Text('Your story starts here.', style: TextStyle(color: ink, fontSize: 14)),
              const SizedBox(height: 22),
              const Divider(color: Color(0xFFE1E6E8)),
              const SizedBox(height: 16),
              const Text('Your posts', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: ink)),
              const SizedBox(height: 8),
              const Text('Your videos and updates will appear here.', style: TextStyle(color: muted)),
            ]),
          ),
        ),
      ],
    );
  }
}

class ProfileStat extends StatelessWidget {
  final String value, label;
  const ProfileStat({super.key, required this.value, required this.label});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(value, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: ink)), Text(label, style: const TextStyle(fontSize: 12, color: muted))]);
}

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  const EmptyState({super.key, required this.icon, required this.title, required this.subtitle});
  @override
  Widget build(BuildContext context) => Center(child: Padding(padding: const EdgeInsets.all(28), child: Column(mainAxisSize: MainAxisSize.min, children: [Icon(icon, size: 52, color: brand), const SizedBox(height: 16), Text(title, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: ink)), const SizedBox(height: 8), Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(color: muted, height: 1.5))])));
}
