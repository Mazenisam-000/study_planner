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

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // LOGIC: Store goals in a List of Maps.
  final List<Map<String, dynamic>> goals = [
    {'subject': 'Flutter', 'hours': 2, 'done': false},
    {'subject': 'Dart', 'hours': 3, 'done': false},
    {'subject': 'Cybersecurity', 'hours': 1, 'done': false},
  ];

  // LOGIC: Add a sample goal.
  void addGoal() {
    setState(() {
      goals.add({
        'subject': 'social engineering',
        'hours': 1,
        'done': false,
      });
    });
  }

  // LOGIC: Toggle goal completion.
  void toggleGoal(int index) {
    setState(() {
      goals[index]['done'] = !goals[index]['done'];
    });
  }

  // LOGIC: Delete a goal.
  void deleteGoal(int index) {
    setState(() {
      goals.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // STATIC: AppBar
      appBar: AppBar(
        title:Center(child: const Text('My Study Planner')),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),

      // STATIC: Body
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // STATIC: Heading
            const Text(
              'My Study Goals',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),

            // CONNECTION: Display goals using ListView.builder.
            Expanded(
              child: ListView.builder(
                itemCount: goals.length,
                itemBuilder: (context, index) {
                  final goal = goals[index];
                  final bool isDone = goal['done'];
                  final int hours = goal['hours'];

                  return Card(
                    color: isDone ? Colors.green[100] : null,
                    child: ListTile(
                      onTap: () => toggleGoal(index),
                      leading: Checkbox(
                        value: isDone,
                        onChanged: (value) => toggleGoal(index),
                      ),
                      title: Text(
                        goal['subject'],
                        style: TextStyle(
                          decoration: isDone
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                          color: isDone ? Colors.grey : null,
                        ),
                      ),
                      subtitle: Text('$hours ${hours == 1 ? 'Hour' : 'Hours'}'),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => deleteGoal(index),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // CONNECTION: FloatingActionButton adds a sample goal.
      floatingActionButton: FloatingActionButton(
        onPressed: addGoal,
        backgroundColor: Colors.green,
        child: const Icon(Icons.add),
      ),
    );
  }
}