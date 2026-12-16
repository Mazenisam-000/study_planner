
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// LOGIC: Main Application
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Study Planner',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomeScreen(),
    );
  }
}

// LOGIC: Home Screen
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  // LOGIC: Store study goals
  List<Map<String, dynamic>> goals = [
    {
      'subject': 'Flutter Development',
      'hours': 3,
      'done': false,
    },
    {
      'subject': 'Database Management',
      'hours': 2,
      'done': false,
    },
    {
      'subject': 'Software Engineering',
      'hours': 4,
      'done': false,
    },
  ];

  // LOGIC: Toggle goal completion
  void toggleGoal(int index) {
    setState(() {
      goals[index]['done'] = !goals[index]['done'];
    });
  }

  // LOGIC: Delete a goal
  void deleteGoal(int index) {
    setState(() {
      goals.removeAt(index);
    });
  }

  // LOGIC: Add a sample goal
  void addGoal() {
    setState(() {
      goals.add({
        'subject': 'Mobile Development',
        'hours': 3,
        'done': false,
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // CONNECTION: AppBar
      appBar: AppBar(
        title: const Text('My Study Planner'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      // CONNECTION: Connect goals data to ListView
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              'My Study Goals',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Expanded(
              child: goals.isEmpty
                  ? const Center(
                      child: Text('No study goals available'),
                    )
                  : ListView.builder(
                      itemCount: goals.length,
                      itemBuilder: (context, index) {

                        final goal = goals[index];

                        return Card(
                          child: ListTile(
                            leading: const Icon(
                              Icons.school,
                              color: Colors.blue,
                            ),

                            title: Text(
                              goal['subject'],
                              style: TextStyle(
                                decoration: goal['done']
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                                color: goal['done']
                                    ? Colors.grey
                                    : Colors.black,
                              ),
                            ),

                            subtitle: Text(
                              'Study Hours: ${goal['hours']} hours',
                            ),

                            // CONNECTION: Checkbox
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [

                                Checkbox(
                                  value: goal['done'],
                                  onChanged: (value) {
                                    toggleGoal(index);
                                  },
                                ),

                                // CONNECTION: Delete button
                                IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                  onPressed: () {
                                    deleteGoal(index);
                                  },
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
      ),

      // CONNECTION: Add button
      floatingActionButton: FloatingActionButton(
        onPressed: addGoal,
        child: const Icon(Icons.add),
      ),
    );
  }
}
