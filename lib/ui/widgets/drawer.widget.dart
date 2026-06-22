import 'package:flutter/material.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white,
                  Theme.of(context).appBarTheme.backgroundColor as Color,
                ],
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleAvatar( radius: 50,
                  backgroundImage: AssetImage(""),
                ),
                CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage(""),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                ListTile(
                  title: Text("Home"),
                  leading: Icon(Icons.home),
                  trailing: Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, "/home");
                  },
                ),
                ListTile(
                  title: Text("Products"),
                  leading: Icon(Icons.list),
                  trailing: Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, "/products");
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}