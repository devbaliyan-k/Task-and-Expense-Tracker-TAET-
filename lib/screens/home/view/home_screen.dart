import 'package:flutter/material.dart';
import 'package:task_manager_and_expense_tracker/screens/expenses/view/expenses_screen.dart';
import 'package:task_manager_and_expense_tracker/screens/tasks/view/task_screen.dart';
import 'package:task_manager_and_expense_tracker/utils/app_imports/app_imports.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this); // Two tabs
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'TAET',
        trailingIcons: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Icon(Icons.notifications_rounded),
          )
        ],
      ),
      backgroundColor: Colors.green,
      body: Column(
        children: [
          TabBar(
            controller: _tabController,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white60,
            indicatorColor: Colors.white,
            tabs: const [
              Tab(text: 'Tasks'),
              Tab(text: 'Expenses'),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [
                TasksScreen(),
                ExpensesScreen()
              ],
            ),
          ),
        ],
      ),
    );
  }
}
