import 'package:flutter/material.dart';
import 'package:ecom_app/ui/widgets/drawer.widget.dart';
import 'package:ecom_app/ui/widgets/header.widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DrawerWidget(),
      appBar: AppBar(
        title: Text("Home Page"),
        actions: [
          CartBadge()
        ]
      ),
      body: Center(child: Text("Home Page")),
    );
  }
}