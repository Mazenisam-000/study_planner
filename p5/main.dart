import 'package:flutter/material.dart';

import 'database_helper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await DatabaseHelper().initDatabase();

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
      theme: ThemeData(primarySwatch: Colors.blue),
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
  // LOGIC: Database object
  final DatabaseHelper database = DatabaseHelper();

  // LOGIC: Store study goals
  List<Map<String, dynamic>> goals = [];

  // LOGIC: Load saved goals when screen opens
  @override
  void initState() {
    super.initState();
    loadGoals();
  }

  Future<void> loadGoals() async {
    final savedGoals = await database.getGoals();

    if (!mounted) return;

    setState(() {
      goals = savedGoals;
    });
  }

  // LOGIC: Calculate total hours
  int get totalHours {
    return goals.fold(0, (sum, goal) => sum + (goal['hours'] as int));
  }

  // LOGIC: Count completed goals
  int get completedGoals {
    return goals.where((goal) => goal['done'] == true).length;
  }

  // LOGIC: Count remaining goals
  int get remainingGoals {
    return goals.where((goal) => goal['done'] == false).length;
  }

  // LOGIC: Toggle goal completion
  Future<void> toggleGoal(int index) async {
    final goal = goals[index];

    final newStatus = !(goal['done'] as bool);

    await database.updateGoal(goal['id'] as int, newStatus);

    if (!mounted) return;

    setState(() {
      goals[index]['done'] = newStatus;
    });
  }

  // LOGIC: Delete goal
  Future<void> deleteGoal(int index) async {
    final id = goals[index]['id'] as int;

    await database.deleteGoal(id);

    if (!mounted) return;

    setState(() {
      goals.removeAt(index);
    });
  }

  // CONNECTION: Open AddGoalScreen
  Future<void> openAddGoalScreen() async {
    final newGoal = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(builder: (context) => const AddGoalScreen()),
    );

    if (newGoal != null) {
      // LOGIC: Save goal in database
      final id = await database.insertGoal(newGoal);

      if (!mounted) return;

      setState(() {
        goals.add({...newGoal, 'id': id});
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // STATIC: AppBar
      appBar: AppBar(
        title: const Text('My Study Planner'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'My Study Goals',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            // CONNECTION: Statistics Cards
            Row(
              children: [
                Expanded(
                  child: StatCard(
                    title: 'Total Hours',
                    value: totalHours.toString(),
                    icon: Icons.access_time,
                    color: Colors.blue,
                  ),
                ),

                Expanded(
                  child: StatCard(
                    title: 'Completed',
                    value: completedGoals.toString(),
                    icon: Icons.check_circle,
                    color: Colors.green,
                  ),
                ),

                Expanded(
                  child: StatCard(
                    title: 'Remaining',
                    value: remainingGoals.toString(),
                    icon: Icons.pending_actions,
                    color: Colors.orange,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            const Text(
              'Study Goals List',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            // CONNECTION: Display saved goals
            Expanded(
              child: goals.isEmpty
                  ? const Center(
                      child: Text(
                        'No study goals yet!',
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                      ),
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

                            // CONNECTION: Toggle goal
                            onTap: () {
                              toggleGoal(index);
                            },

                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Checkbox(
                                  value: goal['done'],
                                  onChanged: (value) {
                                    toggleGoal(index);
                                  },
                                ),

                                // CONNECTION: Delete goal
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

      // CONNECTION: Open Add Goal Screen
      floatingActionButton: FloatingActionButton(
        onPressed: openAddGoalScreen,
        child: const Icon(Icons.add),
      ),
    );
  }
}

// LOGIC: Reusable Statistics Card
class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,

      child: Padding(
        padding: const EdgeInsets.all(8),

        child: Column(
          children: [
            Icon(icon, color: color, size: 25),

            const SizedBox(height: 5),

            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}

// LOGIC: Add Goal Screen
class AddGoalScreen extends StatefulWidget {
  const AddGoalScreen({super.key});

  @override
  State<AddGoalScreen> createState() => _AddGoalScreenState();
}

class _AddGoalScreenState extends State<AddGoalScreen> {
  // LOGIC: Text Controllers
  final TextEditingController subjectController = TextEditingController();

  final TextEditingController hoursController = TextEditingController();

  String? subjectError;
  String? hoursError;

  // LOGIC: Validate and save goal
  void saveGoal() {
    String subject = subjectController.text.trim();

    int? hours = int.tryParse(hoursController.text.trim());

    setState(() {
      subjectError = subject.isEmpty ? 'Please enter a subject name' : null;

      hoursError = hours == null || hours <= 0
          ? 'Enter a number greater than 0'
          : null;
    });

    if (subjectError != null || hoursError != null) {
      return;
    }

    // CONNECTION: Return goal to Home Screen
    Navigator.pop(context, {'subject': subject, 'hours': hours, 'done': false});
  }

  // LOGIC: Dispose controllers
  @override
  void dispose() {
    subjectController.dispose();
    hoursController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Goal'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Create a Study Goal',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 25),

            // STATIC: Subject TextField
            TextField(
              controller: subjectController,

              decoration: InputDecoration(
                labelText: 'Subject Name',
                hintText: 'Example: Flutter Development',
                border: const OutlineInputBorder(),
                errorText: subjectError,
                prefixIcon: const Icon(Icons.book),
              ),
            ),

            const SizedBox(height: 20),

            // STATIC: Hours TextField
            TextField(
              controller: hoursController,
              keyboardType: TextInputType.number,

              decoration: InputDecoration(
                labelText: 'Study Hours',
                hintText: 'Example: 3',
                border: const OutlineInputBorder(),
                errorText: hoursError,
                prefixIcon: const Icon(Icons.access_time),
              ),
            ),

            const SizedBox(height: 30),

            // CONNECTION: Save Button
            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: saveGoal,

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(15),
                ),

                child: const Text('Save Goal', style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
