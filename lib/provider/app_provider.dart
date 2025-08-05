import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:task_manager_and_expense_tracker/screens/splash/provider/splash_provider.dart';

class AppProvider{
  static final List<SingleChildWidget> appProvider= [
    ChangeNotifierProvider(create: (_) => SplashProvider())
  ];
}