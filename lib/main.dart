import 'package:flutter_portfolio/view%20model/app_theme/app_theme.dart';
import 'package:flutter_portfolio/view/home/home.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => MyAppState();

  static MyAppState of(BuildContext context) =>
      context.findAncestorStateOfType<MyAppState>()!;
}

class MyAppState extends State<MyApp> {
  final ValueNotifier<ThemeMode> notifier = ValueNotifier(ThemeMode.dark);

  void toggleTheme() {
    notifier.value =
        notifier.value == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: notifier,
      builder: (context, mode, child) {
        return MaterialApp(
          title: 'Owais Ahmed — Senior Flutter & Full-Stack Engineer',
          debugShowCheckedModeBanner: false,
          themeMode: mode,
          theme: lightTheme(context),
          darkTheme: darkTheme(context),
          home: const HomePage(),
        );
      },
    );
  }
}
