import 'package:flutter/material.dart';
import 'welcome_page.dart';
import 'countries_page.dart';
import 'country_detail_page.dart';
import 'about_page.dart';

void main() {
  runApp(const AtlasGeoApp());
}

class AtlasGeoApp extends StatelessWidget {
  const AtlasGeoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Atlas Géographique',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      initialRoute: '/',
      routes: {
        '/': (context) => const WelcomePage(),
        '/countries': (context) => const CountriesPage(),
        '/about': (context) => const AboutPage(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == CountryDetailPage.routeName) {
          final country = settings.arguments;
          return MaterialPageRoute(
            builder: (context) => CountryDetailPage(country: country),
          );
        }
        return null;
      },
    );
  }
}
