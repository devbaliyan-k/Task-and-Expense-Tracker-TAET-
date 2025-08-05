import 'package:task_manager_and_expense_tracker/utils/app_imports/app_imports.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _navigated = false;
  @override
  void initState() {
    super.initState();

    final splashProvider = Provider.of<SplashProvider>(context, listen: false);
    splashProvider.startAnimation();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[900],
      body:Center(
        child: Consumer<SplashProvider>(
          builder: (context, splashProvider, _) {
            return AnimatedOpacity(
              duration: const Duration(seconds: 2),
              opacity: splashProvider.opacity,
              onEnd: (){
                if(!_navigated){
                  _navigated = true;

                  WidgetsBinding.instance.addPostFrameCallback((_){
                    if(mounted){
                      context.go(RouteNames.home);
                    }
                  });

                }
              },
              child: Container(
                width: MediaQuery.sizeOf(context).width * 0.5,
                height: MediaQuery.sizeOf(context).height * 0.2,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white70,
                      blurRadius: 20,
                      spreadRadius: 5,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/TAET_logo.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            );
          },
        ),
      ),

    );
  }
}
