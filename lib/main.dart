import 'package:flutter/material.dart';
// Apne actual theme aur router files ko import karein jab wo ban jayein
// import 'core/theme/app_theme.dart';
// import 'routes/app_router.dart';
import 'features/home/screens/home_screen.dart';

void main() async {
  // Flutter bindings ko initialize karna zaroori hai async main() ke liye
  WidgetsFlutterBinding.ensureInitialized();

  // Yahan par aap apni services initialize kar sakte hain
  // Example: await SupabaseService.initialize();
  // Example: await SecureStorage.init();

  runApp(const TaskTroApp());
}

class TaskTroApp extends StatelessWidget {
  const TaskTroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TaskTro',
      debugShowCheckedModeBanner: false,
      
      // Theme setup (jab aapka app_theme.dart ready ho jaye tab isko uncomment karke use karein)
      // theme: AppTheme.lightTheme,
      // darkTheme: AppTheme.darkTheme,
      // themeMode: ThemeMode.system,

      // Routing setup (Abhi ke liye direct HomeScreen dikha rahe hain)
      // Jab GoRouter ya AutoRoute setup ho jaye, tab `home` hata kar `routerConfig` use karein:
      // routerConfig: AppRouter.router,
      home: const HomeScreen(),
    );
  }
}