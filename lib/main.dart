import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models/cart.dart';
import 'screens/home_screen.dart';
import 'services/product_api.dart';
import 'theme.dart';

void main() {
  runApp(VigilanteApp(api: ProductApi()));
}

class VigilanteApp extends StatelessWidget {
  const VigilanteApp({super.key, required this.api});

  final ProductApi api;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<ProductApi>.value(value: api),
        ChangeNotifierProvider(create: (_) => Cart()),
      ],
      child: MaterialApp(
        title: 'Vigilante',
        debugShowCheckedModeBanner: false,
        theme: buildTheme(Brightness.light),
        darkTheme: buildTheme(Brightness.dark),
        themeMode: ThemeMode.system,
        home: const HomeScreen(),
      ),
    );
  }
}
