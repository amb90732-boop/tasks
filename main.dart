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
      home: const MainScreen(),
    );
  }
}

class Todo {
  String title;
  bool isDone;
  Todo(this.title, this.isDone);
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  List<Todo> todos = [
    Todo("Learn flutter", true),
    Todo("Build Counter App", true),
    Todo("Make todo a list App", false),
  ];

  void addTodo() {
    setState(() {
      todos.add(Todo('New todo', false));
    });
  }

  final pages = const [HomePage(), CompletedPage(), StatePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.check_circle),
            label: "Completed",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "Stats"),
        ],
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("todos")),

      floatingActionButton: FloatingActionButton(
        onPressed: () {},

        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add, color: Colors.white),
      ),

      body: ListView(
        children: const [
          CheckboxListTile(
            value: true,
            onChanged: null,
            title: Text("Learn flutter"),
          ),
        ],
      ),
    );
  }
}

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Todos")),

//       floatingActionButton: FloatingActionButton(
//         onPressed: () {},
//         backgroundColor: Colors.blue,
//         foregroundColor: Colors.white,
//         child: const Icon(Icons.add, color: Colors.white),
//       ),

//       body: ListView(
//         children: const [
//           CheckboxListTile(
//             value: true,
//             onChanged: null,
//             title: Text("Learn flutter"),
//           ),

//           CheckboxListTile(
//             value: true,
//             onChanged: null,
//             title: Text("Builder a counter App"),
//           ),

//           CheckboxListTile(
//             value: false,
//             onChanged: null,
//             title: Text(" a todo List App"),
//           ),
//         ],
//       ),
//     );
//   }
// }

//the second page(Completed);

class CompletedPage extends StatelessWidget {
  const CompletedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Completed Todos")),

      body: ListView(
        children: const [
          ListTile(title: Text("Learn flutter")),
          ListTile(title: Text("Build a counter App")),
        ],
      ),
    );
  }
}

class StatePage extends StatelessWidget {
  const StatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Stats")),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Total Todos: 3",
              style: TextStyle(fontSize: 30, color: Colors.black),
            ),
            SizedBox(height: 20),
            Text(
              "Completed: 2",
              style: TextStyle(fontSize: 30, color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }
}
