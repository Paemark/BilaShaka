import 'package:bila_shaka/components/constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class About extends StatelessWidget {
  
  final websiteUrl = Uri.parse('https://www.bilashaka.ke');
  final fbUrl = Uri.parse('https://facebook.com/bilashakabrewery');
  final xUrl = Uri.parse('https://twitter.com/bilashakabrew');
  final instagramUrl = Uri.parse('http://instagram.com/bilashakabrewery');

  Future<void> _makingPhoneCall() async {
    var url = Uri.parse("tel:+254774888888");
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(14.0),
          child: Column(
            children: [
              CircleAvatar(
                child: Image.asset('assets/imgs/lo3.png'),
                backgroundColor: Colors.black87,
                radius: 120.0,
              ),
              SizedBox(height: 10.0),
              Divider(),
              Text('Brewed Without A Doubt.', style: kHeadingText,),
              Divider(),
              Text(
                'We are an independent craft brewery with a goal to produce the best beer we can. Now delivered to your home.',
                style: kDescripText,
              ),
              SizedBox(height: 20.0),
              Divider(),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    onPressed: () {
                      launchUrl(websiteUrl,mode: LaunchMode.externalApplication);
                    },
                    icon: Icon(FontAwesomeIcons.globeAfrica),
                    iconSize: 30.0,
                  ),
                  IconButton(
                    onPressed: () {
                      launchUrl(fbUrl,mode: LaunchMode.externalApplication);
                    },
                    icon: Icon(FontAwesomeIcons.facebook),
                    iconSize: 30.0,
                  ),
                  IconButton(
                    onPressed: () {
                      launchUrl(xUrl,mode: LaunchMode.externalApplication);
                    },
                    icon: Icon(FontAwesomeIcons.x),
                    iconSize: 30.0,
                  ),
                  IconButton(
                    onPressed: () {
                      launchUrl(instagramUrl,mode: LaunchMode.externalApplication);
                    },
                    icon: Icon(FontAwesomeIcons.instagram),
                    iconSize: 30.0,
                  ),
                  IconButton(
                    onPressed: _makingPhoneCall,
                    icon: Icon(FontAwesomeIcons.squarePhone),
                    iconSize: 30.0,
                  ),

                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
