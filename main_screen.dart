import 'package:flutter/material.dart';
import 'login_screen.dart';

void main() {
  runApp(const MaterialApp(home: MainScreen()));
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeTab(),
    const CameraGridTab(),
    const CameraListPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'OWLGUARD',
          style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.blue),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 10,
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          backgroundColor: Colors.white,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
            BottomNavigationBarItem(
              icon: Icon(Icons.grid_view),
              label: 'Grille',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.videocam), label: 'Live'),
          ],
        ),
      ),
    );
  }
}

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.security, size: 80, color: Colors.blue),
          const SizedBox(height: 20),
          Text(
            'Système Activé',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.grey[800],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Surveillance en temps réel',
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }
}

class CameraGridTab extends StatelessWidget {
  const CameraGridTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView.count(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: List.generate(4, (index) {
          return Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {},
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.videocam, size: 40, color: Colors.blue[700]),
                  const SizedBox(height: 10),
                  Text(
                    'Caméra ${index + 1}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'En ligne',
                    style: TextStyle(color: Colors.green[600], fontSize: 12),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class CameraListPage extends StatelessWidget {
  const CameraListPage({super.key});

  final List<Camera> cameras = const [
    Camera(name: 'Entrée Principale', isOnline: true),
    Camera(name: 'Jardin', isOnline: false),
    Camera(name: 'Garage', isOnline: true),
    Camera(name: 'Salon', isOnline: true),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: cameras.length,
      itemBuilder: (context, index) {
        final camera = cameras[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ListTile(
            leading: Icon(
              camera.isOnline ? Icons.videocam : Icons.videocam_off,
              color: camera.isOnline ? Colors.blue : Colors.grey,
              size: 32,
            ),
            title: Text(
              camera.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              camera.isOnline ? 'Connectée' : 'Hors ligne',
              style: TextStyle(
                color: camera.isOnline ? Colors.green : Colors.red,
              ),
            ),
            trailing: ElevatedButton(
              onPressed: () {
                // Action pour voir le flux live
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: const Text('LIVE', style: TextStyle(color: Colors.white)),
            ),
          ),
        );
      },
    );
  }
}

class Camera {
  final String name;
  final bool isOnline;

  const Camera({required this.name, required this.isOnline});
}
