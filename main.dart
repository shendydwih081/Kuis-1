import 'package:flutter/material.dart';
import 'product_grid.dart';
import 'student_profile.dart';
import 'contact_list.dart';
import 'dashboard.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UI/UX Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const MainNavigation(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainNavigation extends StatelessWidget {
  const MainNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kuis UI/UX Flutter - PM'),
        backgroundColor: Colors.blue.shade700,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Header
            const Text(
              'Pilih Soal untuk Dilihat:',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            
            // Tombol Navigasi
            Expanded(
              child: ListView(
                children: [
                  _buildNavigationButton(
                    context,
                    'Soal 1 - Grid Produk',
                    Icons.grid_view,
                    Colors.blue,
                    const ProductGrid(),
                  ),
                  _buildNavigationButton(
                    context,
                    'Soal 2 - Profil Mahasiswa',
                    Icons.person,
                    Colors.purple,
                    const StudentProfileCard(),
                  ),
                  _buildNavigationButton(
                    context,
                    'Soal 3 - Daftar Kontak',
                    Icons.contacts,
                    Colors.teal,
                    const ContactList(),
                  ),
                  _buildNavigationButton(
                    context,
                    'Soal 4 - Dashboard',
                    Icons.dashboard,
                    Colors.indigo,
                    const DashboardPage(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationButton(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    Widget page,
  ) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 4,
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },
      ),
    );
  }
}