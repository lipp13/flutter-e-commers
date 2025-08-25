import 'package:flutter/material.dart';
import 'detail_screen.dart';
import 'profil_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Map<String, dynamic>> services = const [
    {"icon": Icons.directions_run, "label": "Running"},
    {"icon": Icons.fitness_center, "label": "Gym"},
    {"icon": Icons.sports_basketball, "label": "Basket"},
    {"icon": Icons.sports_soccer, "label": "Soccer"},
    {"icon": Icons.sports_tennis, "label": "Tennis"},
    {"icon": Icons.more_horiz, "label": "More"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "SportsLine",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.blue[800],
      ),
      body: Column(
        children: [
          // Banner
          Container(
            margin: const EdgeInsets.all(12),
            height: 150,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.blue[200],
              image: const DecorationImage(
                image: NetworkImage("https://picsum.photos/400/200"),
                fit: BoxFit.cover,
              ),
            ),
            child: Center(
              child: const Text(
                "Explore Sports Activities",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [
                    Shadow(color: Colors.black26, offset: Offset(2, 2), blurRadius: 4),
                  ],
                ),
              ),
            ),
          ),

          // Grid menu
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: services.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailScreen(
                          title: services[index]["label"],
                          description:
                              "Detail aktivitas olahraga ${services[index]["label"]}.",
                          imageUrl: "https://picsum.photos/400/200",
                        ),
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.blue[100],
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.blue[50],
                          child: Icon(
                            services[index]["icon"],
                            size: 30,
                            color: Colors.blue[800],
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          services[index]["label"],
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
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
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.blue[800],
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });

          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ProfileScreen(),
              ),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.sports),
            label: "Sports",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Account",
          ),
        ],
      ),
    );
  }
}