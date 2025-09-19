import 'package:flutter/material.dart';

void main() {
  runApp(const MidtermApp());
}

class MidtermApp extends StatelessWidget {
  const MidtermApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;


  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sabillano'), 
        leading: const Icon(Icons.menu),
        actions: [
          const Icon(Icons.search),
          Container(
            margin: const EdgeInsets.only(left: 8, right: 8),
            child: const Icon(Icons.notifications),
          ),
        ],
        backgroundColor: Colors.teal,
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.network(
            'https://picsum.photos/id/1060/400/250',
            height: 250,
            fit: BoxFit.cover,
          ),


          const Padding(
            padding: EdgeInsets.all(12.0),
            child: Text(
              'Body',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),


          Container(
            padding: const EdgeInsets.all(12.0),
            color: Colors.teal.shade100,
            child: const Text('This is the first Container.'),
          ),


          Expanded(
            child: Container(
              margin: const EdgeInsets.all(12.0),
              color: Colors.blue.shade100,
              child: const Center(
                child: Text('This is the second, Expanded Container.'),
              ),
            ),
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
