import 'package:flutter/material.dart';

void main() => runApp(const RevGlow());

const neon = Color(0xFFB8FF45);
const dark = Color(0xFF080B10);

class RevGlow extends StatelessWidget {
  const RevGlow({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'REVGlow',
    debugShowCheckedModeBanner: false,
    theme: ThemeData.dark().copyWith(
      scaffoldBackgroundColor: dark,
      colorScheme: const ColorScheme.dark(primary: neon),
    ),
    home: const DiscoverScreen(),
  );
}

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});
  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  final categories = const ['All', 'JDM', 'Luxury', 'Supercars', 'Racing', 'Classic'];
  String selected = 'All';
  int tab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: ListView(
        padding: const EdgeInsets.only(top: 16, bottom: 24),
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Row(children: [
              CircleAvatar(backgroundColor: neon, child: Icon(Icons.bolt, color: Colors.black)),
              SizedBox(width: 12),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('REVGLOW', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2.5, fontSize: 18)),
                Text('WALLPAPERS THAT MOVE YOU', style: TextStyle(color: Colors.white54, fontSize: 8, letterSpacing: 1.2)),
              ]),
              Spacer(),
              Icon(Icons.notifications_none),
            ]),
          ),
          const SizedBox(height: 24),
          Container(
            height: 210,
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                begin: Alignment.topLeft, end: Alignment.bottomRight,
                colors: [Color(0xFF254650), Color(0xFF101721), Color(0xFF382044)],
              ),
            ),
            child: Stack(children: [
              const Align(alignment: Alignment.topLeft, child: Chip(
                label: Text('THE NEW DROP', style: TextStyle(color: Colors.black, fontWeight: FontWeight.w900, fontSize: 9)),
                backgroundColor: neon,
              )),
              Align(alignment: Alignment.centerRight, child: Icon(Icons.directions_car_filled, size: 150, color: neon.withOpacity(.18))),
              const Align(alignment: Alignment.bottomLeft, child: Text(
                'MAKE YOUR\nSCREEN UNLEASHED.',
                style: TextStyle(fontSize: 28, height: 1.05, fontWeight: FontWeight.w900),
              )),
            ]),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 28, 20, 12),
            child: Text('Explore styles', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
          ),
          SizedBox(height: 42, child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            children: categories.map((item) => Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(item),
                selected: selected == item,
                selectedColor: neon,
                onSelected: (_) => setState(() => selected = item),
                labelStyle: TextStyle(color: selected == item ? Colors.black : Colors.white70),
              ),
            )).toList(),
          )),
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 24, 20, 14),
            child: Text('Featured wallpapers', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: .72,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _wallpaper('MIDNIGHT RUN', 'JDM • NEON', [const Color(0xFF16465B), const Color(0xFF542D70)], false),
                _wallpaper('ELECTRIC PULSE', 'SUPERCAR • NIGHT', [const Color(0xFF541A36), const Color(0xFFB83F45)], true),
                _wallpaper('TRACK HUNTER', 'RACING • MOTION', [const Color(0xFF654018), const Color(0xFF9A5425)], false),
                _wallpaper('SHADOWLINE', 'LUXURY • DARK', [const Color(0xFF34404A), const Color(0xFF59636D)], true),
              ],
            ),
          ),
        ],
      )),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF101720),
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.explore_outlined), label: 'Discover'),
          NavigationDestination(icon: Icon(Icons.favorite_border), label: 'Saved'),
          NavigationDestination(icon: Icon(Icons.workspace_premium_outlined), label: 'Premium'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _wallpaper(String name, String tag, List<Color> colors, bool premium) => GestureDetector(
    onTap: () => showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF141B24),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
          const SizedBox(height: 6),
          Text(tag, style: const TextStyle(color: Colors.white54)),
          const SizedBox(height: 18),
          SizedBox(width: double.infinity, child: FilledButton(
            style: FilledButton.styleFrom(backgroundColor: neon, foregroundColor: Colors.black),
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Live wallpaper setup is coming soon.')));
            },
            child: Text(premium ? 'Unlock premium' : 'Preview wallpaper'),
          )),
        ]),
      ),
    ),
    child: Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: colors),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(children: [
        const Positioned(top: 14, right: 14, child: Icon(Icons.motion_photos_on_outlined, color: Colors.white60)),
        Center(child: Icon(Icons.directions_car_filled, size: 90, color: Colors.white.withOpacity(.85))),
        Positioned(left: 12, bottom: 14, child: Text(premium ? 'PREMIUM' : 'FREE', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 9, letterSpacing: 1.4))),
        Positioned(left: 12, right: 8, bottom: 32, child: Text(name, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12))),
        Positioned(left: 12, bottom: 18, child: Text(tag, style: const TextStyle(color: Colors.white70, fontSize: 8))),
      ]),
    ),
  );
}
