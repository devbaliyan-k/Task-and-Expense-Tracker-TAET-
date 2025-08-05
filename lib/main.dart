import 'package:task_manager_and_expense_tracker/provider/app_provider.dart';
import 'package:task_manager_and_expense_tracker/utils/app_imports/app_imports.dart';

void main() {
  runApp(
    MultiProvider(providers: AppProvider.appProvider,
    child: const MyApp(),
    ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Task and Expenses Manager',
      routerConfig: AppRoutes.router,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true
      ),
    );
  }
}
