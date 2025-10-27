import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:staff_app_new/providers/auth_provider.dart';
import 'package:staff_app_new/providers/booking_provider.dart';
import 'package:staff_app_new/providers/bottom_sheet_provider.dart';

import 'package:staff_app_new/repository/auth_repository.dart';
import 'package:staff_app_new/repository/booking_repo.dart';
import 'package:staff_app_new/screens/splash_screen.dart';
import 'core/api_services.dart';
import 'package:intl/date_symbol_data_local.dart';

String? apiBase;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  apiBase = 'http://192.168.29.98:3000';
  print('apibase value ${apiBase}');
  final api = ApiService(apiBase!);
  await initializeDateFormatting('ja_JP');

  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(
        create: (_) => AuthProvider(
              AuthRepository(api),
            )),
    ChangeNotifierProvider(
        create: (_) => BottomNavProvider(
        )),

    ChangeNotifierProvider(
        create: (_) => BookingProvider(BookingRepository(api))),
  ], child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Staff App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const SplashScreen(),
    );
  }
}
