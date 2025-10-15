import 'package:flutter/material.dart';

class Nav extends StatelessWidget {
  const Nav({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.all(8.8),
        children: [
          UserAccountsDrawerHeader(
            accountName: Text("Nilandon"),
            accountEmail: Text("Niladon@gmail.com"),
            currentAccountPicture:CircleAvatar(
              backgroundImage: AssetImage('assete/images/song.jpg'),
            ) ,
          ),
          ListTile(
            title:Text("Home") ,
            onTap: () {
              Navigator.pushNamed(context,'/' );
            },
          ),
           ListTile(
            title:Text("abort") ,
            onTap: () {
              Navigator.pushNamed(context,'/about' );
            },
           ),
          
          ListTile(
            title:Text("change_color") ,
            onTap: () {
              Navigator.pushNamed(context,'/change_color' );
            },
           ),
        ],
      ),
    );
  }
}