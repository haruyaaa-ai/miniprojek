import 'package:flutter/material.dart';
import 'about_page.dart';

class ProfilePage extends StatefulWidget {
  final Function(ThemeMode) onThemeChanged;

  const ProfilePage({required this.onThemeChanged});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String name = 'Tekno';
  String title = 'Scrolling Engineer';
  String description = 'Scrol Fesnuk, Yapping';
  String email = 'tekno@test.com';
  String phone = '+62 812 3456 7890';
  String imageUrl = 'https://flutter.dev/images/flutter-logo-sharing.png';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile Card App'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.brightness_6),
            onSelected: (value) {
              if (value == 'light') widget.onThemeChanged(ThemeMode.light);
              if (value == 'dark') widget.onThemeChanged(ThemeMode.dark);
              if (value == 'system') widget.onThemeChanged(ThemeMode.system);
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'light', child: Text('Light')),
              const PopupMenuItem(value: 'dark', child: Text('Dark')),
              const PopupMenuItem(value: 'system', child: Text('System')),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AboutPage()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Column(
            children: [
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(50),
                        child: Image.network(imageUrl, width: 100, height: 100),
                      ),
                      const SizedBox(height: 16),
                      Text(name, style: Theme.of(context).textTheme.titleLarge),
                      Text(title, style: const TextStyle(color: Colors.grey)),
                      const SizedBox(height: 8),
                      Text(description, textAlign: TextAlign.center),
                      const Divider(height: 30),
                      Text('Email: $email'),
                      Text('Telepon: $phone'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _buildEditForm(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEditForm() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              'Edit Profil',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(labelText: 'Nama'),
              onChanged: (value) => setState(() => name = value),
            ),
            TextField(
              decoration: const InputDecoration(labelText: 'Email'),
              onChanged: (value) => setState(() => email = value),
            ),
            TextField(
              decoration: const InputDecoration(labelText: 'Telepon'),
              onChanged: (value) => setState(() => phone = value),
            ),
          ],
        ),
      ),
    );
  }
}
