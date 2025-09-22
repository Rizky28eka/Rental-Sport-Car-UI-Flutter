import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rentcar_app/pages/main_page.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'utils/theme.dart';
import 'utils/theme_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return ResponsiveSizer(builder: (context, orientation, screenType) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Rent a Car',
            theme: lightThemeData(context),
            darkTheme: darkThemeData(context),
            themeMode: themeProvider.themeMode,
            home: const MainPage(),
          );
        });
      },
    );
  }
}
