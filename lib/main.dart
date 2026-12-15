import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const AndroIOSApp());
}

class AndroIOSApp extends StatelessWidget {
  const AndroIOSApp({super.key});

  @override
  Widget build(BuildContext context) {
    final isApple = Platform.isIOS || Platform.isMacOS;

    if (isApple) {
      return const CupertinoApp(
        title: 'AndroIOS',
        debugShowCheckedModeBanner: false,
        theme: CupertinoThemeData(
          primaryColor: CupertinoColors.activeBlue,
          scaffoldBackgroundColor: CupertinoColors.systemGroupedBackground,
        ),
        home: AndroIOSHome(),
      );
    }

    return MaterialApp(
      title: 'AndroIOS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6750A4)),
      ),
      home: const AndroIOSHome(),
    );
  }
}

class AndroIOSHome extends StatefulWidget {
  const AndroIOSHome({super.key});

  @override
  State<AndroIOSHome> createState() => _AndroIOSHomeState();
}

class _AndroIOSHomeState extends State<AndroIOSHome> {
  int _selectedIndex = 0;

  static const _destinations = <NavigationItem>[
    NavigationItem(icon: Icons.home_rounded, label: 'Home'),
    NavigationItem(icon: Icons.explore_rounded, label: 'Explore'),
    NavigationItem(icon: Icons.favorite_rounded, label: 'Favorites'),
    NavigationItem(icon: Icons.person_rounded, label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    final isApple = Platform.isIOS || Platform.isMacOS;
    final page = switch (_selectedIndex) {
      1 => const ExplorePage(),
      2 => const FavoritesPage(),
      3 => const ProfilePage(),
      _ => const HomePage(),
    };

    if (isApple) {
      return CupertinoTabScaffold(
        tabBar: CupertinoTabBar(
          onTap: (index) => setState(() => _selectedIndex = index),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.house),
              activeIcon: Icon(CupertinoIcons.house_fill),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.compass),
              activeIcon: Icon(CupertinoIcons.compass_fill),
              label: 'Explore',
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.heart),
              activeIcon: Icon(CupertinoIcons.heart_fill),
              label: 'Favorites',
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.person),
              activeIcon: Icon(CupertinoIcons.person_fill),
              label: 'Profile',
            ),
          ],
        ),
        tabBuilder: (context, index) {
          if (index == _selectedIndex) return page;
          return const SizedBox.shrink();
        },
      );
    }

    return Scaffold(
      body: page,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: [
          for (final destination in _destinations)
            NavigationDestination(
              icon: Icon(destination.icon),
              label: destination.label,
            ),
        ],
      ),
    );
  }
}

class NavigationItem {
  const NavigationItem({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final isApple = Platform.isIOS || Platform.isMacOS;

    return isApple
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text('Good morning'),
            ),
            child: SafeArea(child: _HomeContent(isApple: isApple)),
          )
        : Scaffold(
            appBar: AppBar(
              title: const Text('Good morning'),
              actions: [
                IconButton(
                  tooltip: 'Notifications',
                  onPressed: () {},
                  icon: const Icon(Icons.notifications_outlined),
                ),
              ],
            ),
            body: _HomeContent(isApple: isApple),
          );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent({required this.isApple});

  final bool isApple;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Ready for today?',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF6750A4), Color(0xFF9A82C8)],
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'AndroIOS',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'One app. Both platforms.',
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Quick actions',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _ActionCard(
                icon: isApple ? CupertinoIcons.add : Icons.add_rounded,
                label: 'Create',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _ActionCard(
                icon: isApple
                    ? CupertinoIcons.share
                    : Icons.share_outlined,
                label: 'Share',
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          children: [
            Icon(icon),
            const SizedBox(height: 8),
            Text(label),
          ],
        ),
      ),
    );
  }
}

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimplePage(title: 'Explore', icon: Icons.explore_rounded);
  }
}

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimplePage(title: 'Favorites', icon: Icons.favorite_rounded);
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SimplePage(title: 'Profile', icon: Icons.person_rounded);
  }
}

class SimplePage extends StatelessWidget {
  const SimplePage({required this.title, required this.icon, super.key});

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final isApple = Platform.isIOS || Platform.isMacOS;
    final content = Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 48),
          const SizedBox(height: 12),
          Text(title, style: Theme.of(context).textTheme.headlineSmall),
        ],
      ),
    );

    return isApple
        ? CupertinoPageScaffold(
            navigationBar: CupertinoNavigationBar(middle: Text(title)),
            child: content,
          )
        : Scaffold(
            appBar: AppBar(title: Text(title)),
            body: content,
          );
  }
}
