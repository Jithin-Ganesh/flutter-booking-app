import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:staff_app_new/screens/settings_screen.dart';

import '../providers/bottom_sheet_provider.dart';
import 'booking_list_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int idx = 0;
  final pages = [const BookingListScreen(), SettingsScreen()];
  @override
  Widget build(BuildContext context) {
    final nav = context.watch<BottomNavProvider>();
    return Scaffold(
      body: pages[idx],
      bottomNavigationBar:
      Container(
        height: 88,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            bottomRight: Radius.circular(24),
            bottomLeft: Radius.circular(24),
          ),
          child: BottomNavigationBar(
            backgroundColor: Colors.white,
            currentIndex: nav.currentIndex,
            onTap: (index) => context.read<BottomNavProvider>().setIndex(index),
            selectedItemColor: const Color(0xff002F7B),
            unselectedItemColor: const Color(0xff9DA0A5),
            showUnselectedLabels: true,
            type: BottomNavigationBarType.fixed,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.calendar_today_outlined, size: 18),
                label: '予約',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.notifications_none_outlined, size: 18),
                label: '通知',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.settings, size: 18),
                label: '設定',
              ),
            ],
          ))),
    );
  }
}
