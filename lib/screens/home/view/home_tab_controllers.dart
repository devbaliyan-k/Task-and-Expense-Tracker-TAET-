
import 'package:task_manager_and_expense_tracker/screens/expenses/view/expenses_screen.dart';
import 'package:task_manager_and_expense_tracker/screens/tasks/view/task_screen.dart';

import '../../../utils/app_imports/app_imports.dart';

class TasksExpensesScreen extends StatefulWidget {
  const TasksExpensesScreen({super.key});

  @override
  TasksExpensesScreenState createState() => TasksExpensesScreenState();
}

class TasksExpensesScreenState extends State<TasksExpensesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Tab> myTabs = const [
    Tab(text: 'Tasks'),
    Tab(text: 'Expenses'),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: myTabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Task & Expense Manager'),
        bottom: TabBar(
          controller: _tabController,
          tabs: myTabs,
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          TasksScreen(),
          ExpensesScreen(),
        ],
      ),
    );
  }
}