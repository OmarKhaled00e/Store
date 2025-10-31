import 'package:flutter/material.dart';
import 'package:store/features/home/presentation/view/home_view.dart';
import 'package:store/features/home/presentation/view/update_product._view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Store App',
      initialRoute: HomeView.routeName,
      routes: {
        HomeView.routeName: (context) => const HomeView(),
        UpdateProductView.routeName: (context) => const UpdateProductView(),
      },
    );
  }
}