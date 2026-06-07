import 'package:flutter/material.dart';
import 'package:listify/common/widgets/app_appbar.dart';
import 'package:listify/common/widgets/app_navigation_bar.dart';
import 'package:listify/core/routes/app_routes.dart';
import 'package:listify/features/home/home_screen/home_screen.dart';
import 'package:listify/features/home/widget/app_floating_action_button.dart';
import 'package:listify/features/settings/settings_screen/settings_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final List<Widget> screens = [
    HomeScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(


      appBar:AppAppBar(
        title: "Listify",
        titleStyle: Theme.of(context).textTheme.displayLarge,
        leading: Icon(Icons.menu),
      ) ,
      body: IndexedStack(
        index: currentIndex,
        children: screens,
      ),

      bottomNavigationBar: AppBottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),

      floatingActionButton: currentIndex == 0
    ? AppFloatingActionButton(
        onPressed: () {
  AppRoutes.goToShoppingForm(
    context,
  );
}
      )
    : null,
    );
  }
}