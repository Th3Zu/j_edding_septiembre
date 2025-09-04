import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: BottomNavSample(),
    );
  }
}

class BottomNavSample extends StatefulWidget {
  const BottomNavSample({super.key});

  @override
  State<BottomNavSample> createState() => _BottomNavSampleState();
}

class _BottomNavSampleState extends State<BottomNavSample> {
  int _selectedIndex = 0;

  static final List<Widget> _widgetOptions = <Widget>[
    // Pantalla Principal con rectángulos scrolleables
    SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: 800,
            child: ListView.builder(
              itemCount: 4,
              itemBuilder: (context, index) => Column(
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
                    height: 300,
                    decoration: BoxDecoration(
                      color: Colors.red,
                    ),
                    child: Center(
                      child: Text(
                        'Video ${index + 1}',
                        style: const TextStyle(fontSize: 20),
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 5),
                    height: 70,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                    ),
                    child: Row(
                      children: [
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12.0),
                          child: Icon(Icons.account_circle, size: 40),
                        ),
                        const Expanded(
                          child: Center(
                            child: Text(
                              'titulo de video',
                              style: TextStyle(fontSize: 18),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
    const Text('Shorts'),
    const Text('Añadir video(???)'),
    const Text('Suscripciones'),
    const Text('Biblioteca'),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Control_01')),
      body: Center(child: _widgetOptions.elementAt(_selectedIndex)),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, 
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_filled),
            label: 'Principal',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.videocam_outlined),
            label: 'Shorts',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.filter_outlined),
            label: 'Suscripciones',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_library_outlined),
            label: 'Biblioteca',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.black,
        onTap: _onItemTapped,
      ),
    );
  }
}