import 'package:flutter/material.dart';
import 'news_page.dart';
import 'score_page.dart';
import 'settings_page.dart';
import '../widgets/match_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    MatchResultsPage(), 
    NewsPage(),         
    ScorePage(),        
    SettingsPage(),    
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green[800],
        title: const Text('Football App'),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      drawer: Drawer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.green[800]),
              currentAccountPicture: const CircleAvatar(
                backgroundImage: AssetImage('assets/profile.jpg'),
              ),
              accountName: const Text('Tom'),
              accountEmail: const Text('Nilandon@gmail.com'),
            ),
            ListTile(
              leading: const Icon(Icons.edit),
              title: const Text('ແກ້ໄຂໂປຟາຍ'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.notifications),
              title: const Text('ການແຈ້ງເຕືອນ'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('ຕັ້ງຄ່າເພີ່ມເຕີມ'),
              onTap: () => setState(() => _currentIndex = 3),
            ),
            const Spacer(),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.redAccent),
              title: const Text('ອອກຈາກລະບົບ', style: TextStyle(color: Colors.redAccent)),
              onTap: () {},
            ),
          ],
        ),
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        backgroundColor: Colors.green,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.sports_soccer), label: 'ການແຂ່ງຂັນ'),
          BottomNavigationBarItem(icon: Icon(Icons.article), label: 'ຂ່າວສານ'),
          BottomNavigationBarItem(icon: Icon(Icons.stars), label: 'ຄະແນນ'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'ຕັ້ງຄ່າ'),
        ],
      ),
    );
  }
}
