import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile Card Example',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 18, 18, 18),
      appBar: AppBar(
        title: const Text("Custom Widget"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        foregroundColor: Colors.white,
      ),

      body: const Center(
        child: ProfileCard(
          name: "Nutthapon Pinasa",
          email: "Pinasa_n@silpakorn.edu",
          phoneNumber: "0923284466",
          position: "Mobile Developer",
          imageUrl:
              "https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEhQ6b0XVJmuMGY6UNhtDyi8znh78jEKucAlZY4SC-3H_QFQ-m6_GK8O5_Yrc4dchEBxkqCo3-e5q4efnObpU1GxpBAjp8slzqLw0FGNDdnI-_5QE0AFJQzqkcDxPJ3BguyL3Q-T944EBcw/s680/E177ydyVoAEml4u.jpg",
        ),
      ),
    );
  }
}

class ProfileCard extends StatelessWidget {
  final String name;
  final String email;
  final String phoneNumber;
  final String position;
  final String imageUrl;

  const ProfileCard({
    super.key,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.position,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(radius: 50, backgroundImage: NetworkImage(imageUrl)),
            const SizedBox(height: 16),
            Text(
              name,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.teal.shade800,
              ),
            ),
            Text(position, style: TextStyle(color: Colors.teal.shade600)),
            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.email, size: 18, color: Colors.teal),
                const SizedBox(width: 6),
                Text(email, style: const TextStyle(color: Colors.black87)),
              ],
            ),

            const SizedBox(height: 6),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.phone, size: 18, color: Colors.teal),
                const SizedBox(width: 6),
                Text(
                  phoneNumber,
                  style: const TextStyle(color: Colors.black87),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
