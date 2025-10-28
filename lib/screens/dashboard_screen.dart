import 'package:flutter/material.dart';
import '../widgets/metric_card.dart';
import 'analisis_screen.dart';
import 'profil_screen.dart';

class DashboardScreen extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    _DashboardView(),
    AnalisisScreen(),
    ProfilScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Analisis Sentimen Desa")),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.analytics),
            label: 'Analisis',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

class _DashboardView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              MetricCard(title: "Jumlah Desa", value: "34"),
              SizedBox(width: 10),
              MetricCard(title: "Rata-rata IDM", value: "0.65"),
            ],
          ),
          SizedBox(height: 20),
          Text("Distribusi Potensi Desa (Mandiri, Maju, Berkembang...)",
              style: TextStyle(color: Colors.black54)),
          Spacer(),
        ],
      ),
    );
  }
}
