import 'package:flutter/material.dart';

import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/chalet_list_screen.dart';
import 'screens/chalet_details_screen.dart';
import 'screens/booking_history_screen.dart';
import 'screens/owner_dashboard.dart';
import 'models/chalet.dart';

void main() {
  runApp(const ChaletApp());
}

class ChaletApp extends StatelessWidget {
  const ChaletApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chalet Booking System',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      initialRoute: LoginScreen.routeName,
      routes: {
        LoginScreen.routeName: (ctx) => const LoginScreen(),
        RegisterScreen.routeName: (ctx) => const RegisterScreen(),
        ChaletListScreen.routeName: (ctx) => const ChaletListScreen(),
        BookingHistoryScreen.routeName: (ctx) => const BookingHistoryScreen(),
        OwnerDashboard.routeName: (ctx) => const OwnerDashboard(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == ChaletDetailsScreen.routeName) {
          final chalet = settings.arguments as Chalet;
          return MaterialPageRoute(
            builder: (_) => ChaletDetailsScreen(chalet: chalet),
          );
        }
        return null;
      },
    );
  }
}
