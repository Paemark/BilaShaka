import 'package:bila_shaka/screens/about.dart';
import 'package:bila_shaka/screens/beer_products.dart';
import 'package:bila_shaka/screens/developer.dart';
import 'package:flutter/material.dart';
import 'package:bila_shaka/components/constants.dart';

class MyDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(

        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: const Color(0XFF009ba6)
            ),
            child: Padding(
              padding: EdgeInsets.all(0.0),
              child: Container(
                width: double.infinity,
                child: CircleAvatar(
                  child: Image.asset('assets/imgs/lo3.png'),
                  backgroundColor: const Color(0XFFe5f5f6),
                ),
              ),
            ),
          ),
          ListTile(
            leading: Icon(Icons.local_drink),
            title: Text(
              'Products',
              style: kDescripText,
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BeerProducts(),
                ),
              );
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.person),
            title: Text(
              'About Us',
              style: kDescripText,
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                  context, MaterialPageRoute(builder: (context) => About()));
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.developer_mode),
            title: Text(
              'Developer',
              style: kDescripText,
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => Developer()));
            },
          ),
          Divider(),
        ],
      ),
    );
  }
}
