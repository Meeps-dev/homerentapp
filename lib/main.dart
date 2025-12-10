import 'package:flutter/material.dart';
import 'package:homerentapp/home_page.dart';
import 'package:homerentapp/menu_page.dart';
import 'package:homerentapp/zoom_home_page.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: EntryApp());
  }
}

class EntryApp extends StatefulWidget {
  const EntryApp({Key? key}) : super(key: key);

  @override
  State<EntryApp> createState() => _EntryAppState();
}

class _EntryAppState extends State<EntryApp> with TickerProviderStateMixin {
  late MenuProvider menuController;
  @override
  void initState() {
    super.initState();
    menuController = MenuProvider(vsync: this)
      ..addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    menuController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => menuController,
      child: ZoomHomePage(
        menuScreen: const MenuPage(),
        contentScreen: Layout(contentBuilder: (cc) => const HomePage()),
      ),
    );
  }
}
