import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

enum HomeSubpage { home, scoutReport, pitScout, note, matchBet }

class _MainAppState extends State<MainApp> with TickerProviderStateMixin {
  int currentPage = 0;
  HomeSubpage currentHomeSubpage = HomeSubpage.home;
  TabController? tabController;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      home: Builder(
        builder: (BuildContext context) {
          return Scaffold(
            appBar: [
              switch (currentHomeSubpage) {
                HomeSubpage.home => AppBar(title: Text('Home')),
                HomeSubpage.scoutReport => AppBar(
                  title: Text('Scout Report'),
                  bottom: TabBar(
                    tabs: [
                      Tab(text: 'MATCH'),
                      Tab(text: 'AUTO'),
                      Tab(text: 'TELEOP'),
                      Tab(text: 'POST-ROUND'),
                    ],
                    controller: tabController,
                  ),
                ),
                HomeSubpage.pitScout => AppBar(
                  title: Text('Pit Scout'),
                  bottom: TabBar(
                    tabs: [
                      Tab(text: 'MATCH'),
                      Tab(text: 'ROBOT INFORMATION'),
                      Tab(text: 'IMAGES'),
                    ],
                    controller: tabController,
                  ),
                ),
                HomeSubpage.note => AppBar(title: Text('Note')),
                HomeSubpage.matchBet => AppBar(),
              },
              AppBar(),
              AppBar(title: Text('Data')),
              AppBar(title: Text('Profile')),
            ][currentPage],
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  builder: (BuildContext context) {
                    return Column(
                      children: [
                        Expanded(
                          child: InkwellButton(
                            icon: Icons.menu_book,
                            name: 'New Report',
                            description:
                                'Scouting reports are used to collect data on a robot for a single match.',
                            onTap: () {
                              resetAndGoToSubpage(
                                context,
                                HomeSubpage.scoutReport,
                              );
                            },
                          ),
                        ),
                        Expanded(
                          child: InkwellButton(
                            icon: Icons.sell,
                            name: 'Pit Scout',
                            description:
                                'Pit scouting reports are used to collect data on a robot\'s capabilities and features.',
                            onTap: () {
                              resetAndGoToSubpage(
                                context,
                                HomeSubpage.pitScout,
                              );
                            },
                          ),
                        ),
                        Expanded(
                          child: InkwellButton(
                            icon: Icons.note,
                            name: 'New Note',
                            description:
                                'Notes are singular observations on robot performance. They are not as comprehensive as scout reports.',
                            onTap: () {
                              resetAndGoToSubpage(context, HomeSubpage.note);
                            },
                          ),
                        ),
                        Expanded(
                          child: InkwellButton(
                            icon: Icons.payments,
                            name: 'Match Bet',
                            description: 'Bet on a match',
                            onTap: () {
                              resetAndGoToSubpage(
                                context,
                                HomeSubpage.matchBet,
                              );
                            },
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
              child: Icon(Icons.add),
            ),
            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerDocked,
            bottomNavigationBar: NavigationBar(
              labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
              selectedIndex: currentPage,
              onDestinationSelected: (i) {
                if (i == 0 && currentPage == 0) {
                  currentHomeSubpage = HomeSubpage.home;
                }
                setState(() {
                  currentPage = i;
                });
              },
              destinations: [
                NavigationDestination(
                  selectedIcon: Icon(Icons.home),
                  icon: Icon(Icons.home_outlined),
                  label: 'Home',
                ),
                NavigationDestination(
                  selectedIcon: Icon(Icons.search),
                  icon: Icon(Icons.search_outlined),
                  label: 'Search',
                ),
                NavigationDestination(
                  selectedIcon: Icon(Icons.insert_chart),
                  icon: Icon(Icons.insert_chart_outlined),
                  label: 'Stats',
                ),
                NavigationDestination(
                  selectedIcon: Icon(Icons.person),
                  icon: Icon(Icons.person_outlined),
                  label: 'Profile',
                ),
              ],
            ),
            body: [
              switch (currentHomeSubpage) {
                HomeSubpage.home => Text('HOME'),
                HomeSubpage.scoutReport => Text('SCOUT'),
                HomeSubpage.pitScout => Text('PITSCOUT'),
                HomeSubpage.note => Text('NOTE'),
                HomeSubpage.matchBet => Text('MATCH BET'),
              },
              Text('dog'),
              Text('sheep'),
              Text('horse'),
            ][currentPage],
          );
        },
      ),
    );
  }

  void resetAndGoToSubpage(BuildContext context, HomeSubpage subpage) {
    setState(() {
      Navigator.pop(context);
      currentPage = 0;
      currentHomeSubpage = subpage;
      tabController = TabController(
        length: switch (currentHomeSubpage) {
          HomeSubpage.home => 0,
          HomeSubpage.scoutReport => 4,
          HomeSubpage.pitScout => 3,
          HomeSubpage.note => 0,
          HomeSubpage.matchBet => 0,
        },
        vsync: this,
      );
    });
  }
}

class InkwellButton extends StatelessWidget {
  const InkwellButton({
    super.key,
    required this.onTap,
    required this.icon,
    required this.name,
    required this.description,
  });

  final VoidCallback onTap;
  final IconData icon;
  final String name;
  final String description;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(50.0),
            child: Icon(icon, size: 30),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
                Text(
                  description,
                  style: TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
