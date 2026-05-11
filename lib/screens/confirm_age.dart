import 'package:bila_shaka/screens/beer_products.dart';
import 'package:flutter/material.dart';
import 'package:bila_shaka/components/constants.dart';
import 'dart:io';

class ConfirmAge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 300.0,
                width: 300.0,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/imgs/lo4.png'),
                  ),
                ),
              ),
              SizedBox(height: 10.0),
              RichText(
                text: TextSpan(
                  text: 'You must be ',
                  style: TextStyle(color: Colors.white, fontSize: 21.0),
                  children: [
                    TextSpan(
                      text: '18',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Colors.red,
                      ),
                    ),
                    TextSpan(text: ' years old to enter.'),
                  ],
                ),
              ),
              SizedBox(height: 10.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BeerProducts(),
                        ),
                      );
                    },
                    child: Text(
                      'Yes',
                      style: kStyleButtonText,
                    ),
                  ),
                  SizedBox(
                    width: 20.0,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepOrange
                    ),
                    onPressed: () => exit(0),
                    child: Text(
                      'No',
                      style: kStyleButtonText,
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
