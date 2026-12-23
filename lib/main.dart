import 'package:flutter/material.dart';
import 'data/asset_catalog.dart';
import 'live/live_room_demo_screen.dart';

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
    AssetGalleryScreen(),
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
          NavigationDestination(icon: Icon(Icons.auto_awesome_outlined), selectedIcon: Icon(Icons.auto_awesome), label: 'Assets'),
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
            height: 132,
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
        mainAxisSize: MainAxisSize.min,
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
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const LiveRoomDemoScreen()),
      ),
      child: Container(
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
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(22), children: [
    const SizedBox(height: 24),
    const Icon(Icons.sensors, size: 54, color: brand),
    const SizedBox(height: 14),
    const Text('LIVEVERSE Studio', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900, color: ink)),
    const SizedBox(height: 8),
    const Text('Prepare your room and explore creator controls.', style: TextStyle(color: muted)),
    const SizedBox(height: 22),
    Card(elevation: 0, color: Colors.white, child: ListTile(
      leading: const Icon(Icons.play_circle_outline, color: brand, size: 30),
      title: const Text('Open live room preview', style: TextStyle(fontWeight: FontWeight.bold, color: ink)),
      subtitle: const Text('Try comments, gifts, follow and guest-seat controls in demo mode.'),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const LiveRoomDemoScreen())),
    )),
    const SizedBox(height: 14),
    const Text('Demo only: this preview does not access your camera or microphone and does not broadcast video.', style: TextStyle(color: muted, fontSize: 12, height: 1.5)),
  ]);
}

class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});
  @override
  Widget build(BuildContext context) => const EmptyState(icon: Icons.notifications_none, title: 'Inbox', subtitle: 'Your messages and notifications will appear here.');
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _displayName = 'Your LIVEVERSE profile';
  String _username = 'your_username';
  String _bio = 'Your story starts here.';

  Future<void> _editProfile() async {
    final name = TextEditingController(text: _displayName);
    final username = TextEditingController(text: _username);
    final bio = TextEditingController(text: _bio);
    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Edit profile'),
        content: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            TextField(controller: name, decoration: const InputDecoration(labelText: 'Display name', prefixIcon: Icon(Icons.person_outline))),
            TextField(controller: username, decoration: const InputDecoration(labelText: 'Username', prefixIcon: Icon(Icons.alternate_email))),
            TextField(controller: bio, maxLines: 3, decoration: const InputDecoration(labelText: 'Bio', prefixIcon: Icon(Icons.edit_note))),
          ]),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(dialogContext, true), child: const Text('Save')),
        ],
      ),
    );
    if (saved == true && mounted) {
      setState(() {
        _displayName = name.text.trim().isEmpty ? 'LIVEVERSE creator' : name.text.trim();
        _username = username.text.trim().replaceAll('@', '').replaceAll(' ', '_');
        _bio = bio.text.trim();
      });
    }
    name.dispose();
    username.dispose();
    bio.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Container(
          height: 176,
          decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFFB9D2CE), Color(0xFFE7DCCB)], begin: Alignment.topLeft, end: Alignment.bottomRight)),
          child: Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: IconButton(
                tooltip: 'Edit profile',
                onPressed: _editProfile,
                icon: const Icon(Icons.settings_outlined, color: ink),
              ),
            ),
          ),
        ),
        Transform.translate(
          offset: const Offset(0, -42),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const CircleAvatar(radius: 48, backgroundColor: Colors.white, child: CircleAvatar(radius: 44, backgroundColor: Color(0xFFD8E2E8), child: Icon(Icons.person, size: 48, color: ink))),
              const SizedBox(height: 10),
              Text(_displayName, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: ink)),
              const SizedBox(height: 4),
              Text('@$_username', style: const TextStyle(color: muted)),
              const SizedBox(height: 14),
              const Row(children: [
                ProfileStat(value: '0', label: 'Following'),
                SizedBox(width: 26),
                ProfileStat(value: '0', label: 'Followers'),
                SizedBox(width: 26),
                ProfileStat(value: '0', label: 'Likes'),
              ]),
              const SizedBox(height: 18),
              Text(_bio, style: const TextStyle(color: ink, fontSize: 14)),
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


class AssetGalleryScreen extends StatefulWidget {
  const AssetGalleryScreen({super.key});

  @override
  State<AssetGalleryScreen> createState() => _AssetGalleryScreenState();
}

class _AssetGalleryScreenState extends State<AssetGalleryScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _motion = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  )..repeat(reverse: true);

  int selected = 0;

  @override
  void dispose() {
    _motion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sections = ['VIP', 'SUPPORT', 'GIFTS', 'ROLES'];
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 20, 18, 28),
      children: [
        const Text('LIVEVERSE ASSETS',
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900, color: ink)),
        const SizedBox(height: 6),
        const Text('Animated identity, badges and live gifts',
            style: TextStyle(color: muted)),
        const SizedBox(height: 18),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(sections.length, (i) => Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(sections[i]),
                selected: selected == i,
                onSelected: (_) => setState(() => selected = i),
                selectedColor: const Color(0xFFDCEBE8),
              ),
            )),
          ),
        ),
        const SizedBox(height: 18),
        if (selected == 0) _vipGallery(),
        if (selected == 1) _supportGallery(),
        if (selected == 2) _giftGallery(),
        if (selected == 3) _roleGallery(),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF4E2),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Text(
            'Preview mode: these are animated UI placeholders. Final licensed artwork and 6–7 second gift animations will replace them when the asset files are ready.',
            style: TextStyle(color: ink, height: 1.45, fontSize: 12),
          ),
        ),
      ],
    );
  }

  Widget _vipGallery() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text('VIP FRAMES · 1–10',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: ink)),
      const SizedBox(height: 12),
      Wrap(spacing: 12, runSpacing: 14,
        children: LiveverseAssetCatalog.vipTiers.map((tier) => _badgeTile(
          tier.label, tier.level,
          [const Color(0xFFB9C6D4), const Color(0xFFC6A7D8), const Color(0xFFE0B76D), const Color(0xFFB77B69)][(tier.level - 1) % 4],
          Icons.workspace_premium,
        )).toList(),
      ),
    ],
  );

  Widget _supportGallery() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text('SUPPORT LEVELS · 1–100',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: ink)),
      const SizedBox(height: 8),
      const Text('Ten progression bands, with a clear level number.',
          style: TextStyle(color: muted)),
      const SizedBox(height: 12),
      Wrap(spacing: 10, runSpacing: 12,
        children: LiveverseAssetCatalog.supportBands.map((band) => _badgeTile(
          '${band.firstLevel.toString().padLeft(2, '0')}–${band.lastLevel}',
          band.band - 1, Color.lerp(const Color(0xFF8DA7B8), const Color(0xFFE2B65F), (band.band - 1) / 9)!,
          Icons.shield,
        )).toList(),
      ),
      const SizedBox(height: 10),
      const Text('Level 100 · Ultimate Legend',
          style: TextStyle(color: brand, fontWeight: FontWeight.bold)),
    ],
  );

  Widget _roleGallery() => Wrap(spacing: 10, runSpacing: 12, children: [
    ...LiveverseAssetCatalog.roles.asMap().entries.map((entry) {
      final i = entry.key;
      final role = entry.value;
      const colors = [Color(0xFFE1B65E), Color(0xFF9B8BC7), Color(0xFF7FA9A1), Color(0xFF7F9EBB), Color(0xFFC58D78), Color(0xFFB9A1C8)];
      const icons = [Icons.diamond, Icons.admin_panel_settings, Icons.verified_user, Icons.shield, Icons.groups, Icons.star];
      return _badgeTile(role.title.toUpperCase(), i + 1, colors[i], icons[i]);
    }),
  ]);

  Widget _giftGallery() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text('ANIMATED LIVE GIFTS',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: ink)),
      const SizedBox(height: 12),
      AnimatedBuilder(
        animation: _motion,
        builder: (context, child) {
          final lift = 8 * _motion.value;
          return Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFFE9E2), Color(0xFFFFF4D9)],
                begin: Alignment.topLeft, end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(children: [
              Transform.translate(
                offset: Offset(0, -lift),
                child: Stack(alignment: Alignment.topCenter, children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 30),
                    child: Icon(Icons.card_giftcard, size: 94, color: Color(0xFFB83F4D)),
                  ),
                  Transform.translate(
                    offset: Offset(0, -lift * .45),
                    child: const Icon(Icons.auto_awesome, size: 42, color: Color(0xFFD6A33F)),
                  ),
                ]),
              ),
              const SizedBox(height: 8),
              const Text('LIVE FEST CAKE',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: ink)),
              const Text('Signature gift · target 6–7 seconds',
                  style: TextStyle(color: muted)),
            ]),
          );
        },
      ),
      const SizedBox(height: 12),
      Wrap(spacing: 10, runSpacing: 10, children: [
        for (final gift in LiveverseAssetCatalog.gifts)
          _giftChip(_giftIcon(gift.id), '${gift.title} · ${gift.demoCoins}'),
      ]),
    ],
  );

  IconData _giftIcon(String id) {
    switch (id) {
      case 'heart': return Icons.favorite;
      case 'star': return Icons.star;
      case 'flower': return Icons.local_florist;
      case 'crown': return Icons.workspace_premium;
      default: return Icons.celebration;
    }
  }

  Widget _giftChip(IconData icon, String label) => Chip(
    avatar: Icon(icon, color: brand, size: 18),
    label: Text(label),
    backgroundColor: Colors.white,
    side: const BorderSide(color: Color(0xFFE3E8E9)),
  );

  Widget _badgeTile(String label, int tier, Color color, IconData icon) =>
      AnimatedBuilder(
        animation: _motion,
        builder: (context, child) => SizedBox(
          width: 96,
          child: Column(children: [
            Transform.scale(
              scale: 1 + (_motion.value * .035),
              child: Container(
                width: 66, height: 66,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: color.withValues(alpha: .18),
                  border: Border.all(color: color, width: 3),
                  boxShadow: [BoxShadow(
                    color: color.withValues(alpha: .20),
                    blurRadius: 8 + tier.toDouble(),
                  )],
                ),
                child: Icon(icon, color: color, size: 31),
              ),
            ),
            const SizedBox(height: 6),
            Text(label, textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: ink)),
          ]),
        ),
      );
}
