import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flower_shop/providers/flower_provider.dart';
import 'package:flower_shop/providers/cart_provider.dart';
import 'package:flower_shop/providers/favorites_provider.dart';
import 'package:flower_shop/screens/main_screen.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => FlowerProvider()),
        ChangeNotifierProvider(create: (context) => CartProvider()),
        ChangeNotifierProvider(create: (context) => FavoritesProvider()),
      ],
      child: MaterialApp(
        title: 'متجر الزهور',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.pink,
          fontFamily: 'Cairo',
          scaffoldBackgroundColor: Colors.grey[50],
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.white,
            foregroundColor: Colors.pink[700],
            elevation: 0,
            centerTitle: true,
            titleTextStyle: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.pink,
            ),
          ),
          bottomNavigationBarTheme: BottomNavigationBarThemeData(
            backgroundColor: Colors.white,
            selectedItemColor: Colors.pink[700],
            unselectedItemColor: Colors.grey[600],
            selectedLabelStyle:
                const TextStyle(fontFamily: 'Cairo', fontSize: 12),
            unselectedLabelStyle:
                const TextStyle(fontFamily: 'Cairo', fontSize: 12),
            type: BottomNavigationBarType.fixed,
            elevation: 8,
          ),
        ),
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('ar', ''),
        ],
        locale: const Locale('ar', ''),
        home: const MainScreen(),
      ),
    );
  }
}
