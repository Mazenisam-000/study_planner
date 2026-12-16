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
      title: 'My Study Planner',
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // STATIC: AppBar
      appBar: AppBar(
        title: Center(child: const Text('My Study Planner')),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),

      // STATIC: Body
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            // STATIC: Heading
            Text(
              'My Study Goals',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 15),

            // STATIC: Goal cards
            Card(
              child: ListTile(
                leading: Icon(Icons.code),
                title: Text('Flutter'),
                subtitle: Text('2 Hours'),
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.computer),
                title: Text('Dart'),
                subtitle: Text('3 Hours'),
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.security),
                title: Text('Cybersecurity'),
                subtitle: Text('1 Hour'),
              ),
            ),
          ],
        ),
      ),

      // STATIC: FloatingActionButton
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.green,
        child: const Icon(Icons.add),
      ),
    );
  }
}