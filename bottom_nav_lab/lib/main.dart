import 'package:flutter/material.dart';

void main() => runApp(const BottomNavApp());


class BottomNavApp extends StatelessWidget {
  const BottomNavApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bottom Naviagtion',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const MainScreen(),

    );
  }
}
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  static const List<Widget> _screens =
  [
    HomeScreen(),
    FavoriteScreen(),
    ProfileScreen(),
  ];
  void _onItemTapped( int index){
    setState(() {_selectedIndex = index;

    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bottom Nsvigation Demo')),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar
        (items: const <BottomNavigationBarItem>
      [BottomNavigationBarItem(icon: Icon(Icons.home),label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.favorite),
        label: 'Favorites',
        ),
        BottomNavigationBarItem(icon: Icon(Icons.person),
          label: 'profile',
        ),
      ],
      currentIndex : _selectedIndex ,
        onTap: _onItemTapped ,
      ),
    );

  }
}











  class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
  return Center(
    child: ElevatedButton(
        child: const Text("Go to Details"),
        onPressed: (){
    Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const DetailScreen(),
          ),

    );
    },
    ),
  );
  }
  }

  class DetailScreen extends StatelessWidget {
    const DetailScreen({super.key});

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(title: const Text('Details')),
        body: Center(
          child: ElevatedButton(onPressed: () => Navigator.pop(context),
            child: const Text(' go Back'),
          )
        )
      );
    }
  }


    class FavoriteScreen extends StatelessWidget {
    const FavoriteScreen ({super.key});

    @override
    Widget build(BuildContext context) {
    return const Center(child: Text('your favorite items apear here.'));
    }
    }




  class ProfileScreen extends StatelessWidget {
  const ProfileScreen  ({super.key});

  @override
  Widget build(BuildContext context) {
  return const Center(child: Text('user profile info'));
  }
  }
