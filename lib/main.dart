import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  final RandomData statelessSeed = RandomData.generate();

  runApp(MyApp(statelessSeed: statelessSeed));
}

String generateRandomString() {
  const characters =
      'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
  Random random = Random();
  return List.generate(
    10,
    (index) => characters[random.nextInt(characters.length)],
  ).join();
}

int generateRandomNumber() {
  Random random = Random();
  return random.nextInt(100); 
}

class RandomData {
  final String text;
  final int number;

  const RandomData({required this.text, required this.number});

  factory RandomData.generate() =>
      RandomData(text: generateRandomString(), number: generateRandomNumber());
}

class MyApp extends StatelessWidget {
  final RandomData statelessSeed;
  const MyApp({super.key, required this.statelessSeed});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stateless vs Stateful Navigation Demo',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: HomeMenu(statelessSeed: statelessSeed),
    );
  }
}

class HomeMenu extends StatelessWidget {
  final RandomData statelessSeed;
  const HomeMenu({super.key, required this.statelessSeed});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stateless & Stateful')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ListTile(
              title: const Text('StatelessWidget + Navigasi'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => StatelessHome(seed: statelessSeed),
                  ),
                );
              },
            ),
            const Divider(),
            ListTile(
              title: const Text('StatefulWidget + Navigasi'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const StatefulHome(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class StatelessHome extends StatelessWidget {
  final RandomData seed;
  const StatelessHome({super.key, required this.seed});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stateless Home')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Data dihasilkan saat app pertama kali dibuka:',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Text('String: '),
                    Expanded(
                      child: Text(seed.text,
                          style: const TextStyle(fontFamily: 'monospace')),
                    ),
                  ],
                ),
                Row(
                  children: [
                    const Text('Angka : '),
                    Text('${seed.number}',
                        style: const TextStyle(fontFamily: 'monospace')),
                  ],
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  icon: const Icon(Icons.open_in_new),
                  label: const Text('Buka Detail'),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => StatelessDetail(data: seed),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 8)
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class StatelessDetail extends StatelessWidget {
  final RandomData data;
  const StatelessDetail({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stateless Detail')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Detail menerima data yang sama:',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('String: ${data.text}', style: const TextStyle(fontFamily: 'monospace')),
            Text('Angka : ${data.number}', style: const TextStyle(fontFamily: 'monospace')),
            const SizedBox(height: 16)
          ],
        ),
      ),
    );
  }
}

class StatefulHome extends StatefulWidget {
  const StatefulHome({super.key});

  @override
  State<StatefulHome> createState() => _StatefulHomeState();
}

class _StatefulHomeState extends State<StatefulHome> {
  late RandomData current;

  @override
  void initState() {
    super.initState();
    current = RandomData.generate();
  }

  void regenerate() {
    setState(() {
      current = RandomData.generate();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stateful Home')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Data state saat ini:',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Text('String: '),
                    Expanded(
                      child: Text(current.text,
                          style: const TextStyle(fontFamily: 'monospace')),
                    ),
                  ],
                ),
                Row(
                  children: [
                    const Text('Angka : '),
                    Text('${current.number}',
                        style: const TextStyle(fontFamily: 'monospace')),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.refresh),
                        label: const Text('Regenerate'),
                        onPressed: regenerate,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton.icon(
                        icon: const Icon(Icons.open_in_new),
                        label: const Text('Buka Detail'),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => StatefulDetail(data: current),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8)
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class StatefulDetail extends StatelessWidget {
  final RandomData data;
  const StatefulDetail({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stateful Detail')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Detail menerima state terakhir:',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('String: ${data.text}', style: const TextStyle(fontFamily: 'monospace')),
            Text('Angka : ${data.number}', style: const TextStyle(fontFamily: 'monospace')),
            const SizedBox(height: 16)
          ],
        ),
      ),
    );
  }
}
