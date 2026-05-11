import 'package:bila_shaka/components/constants.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class Developer extends StatelessWidget {

  final pmdUri = Uri.parse('https://paemark.co.ke');
  final linkedinUri = Uri.parse('https://www.linkedin.com/in/paemark-designers');
  final XUri = Uri.parse('https://twitter.com/paemark254');
  final instagramUri = Uri.parse('https://www.instagram.com/peterzouk');

  Future<void> _makingPhoneCall() async {
    var url = Uri.parse("tel:+254727547290");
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
          padding: const EdgeInsets.all(14.0),
          child: ListView(
            children: [
              Container(
                margin: EdgeInsets.only(top: 30.0),
                height: height * 0.3,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/imgs/logo.png'),
                  ),
                ),
              ),
              SizedBox(height: 10.0),
              Divider(),
              Text(
                'Paemark Designers is a design company where we deliver creative, brand-driven and focused design solutions to businesses, corporate and individual.\n\nOur core business is in web , mobile and architectural design & development.',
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
                      launchUrl(pmdUri,mode: LaunchMode.externalApplication);
                    },
                    icon: Icon(FontAwesomeIcons.globeAfrica),
                    iconSize: 30.0,
                  ),
                  IconButton(
                    onPressed: () {
                      launchUrl(linkedinUri,mode: LaunchMode.externalApplication);
                    },
                    icon: Icon(FontAwesomeIcons.linkedin),
                    iconSize: 30.0,
                  ),
                  IconButton(
                    onPressed: () {
                      launchUrl(XUri,mode: LaunchMode.externalApplication);
                    },
                    icon: Icon(FontAwesomeIcons.x ),
                    iconSize: 30.0,
                  ),
                  IconButton(
                    onPressed: () {
                      launchUrl(instagramUri,mode: LaunchMode.externalApplication);
                    },
                    icon: Icon(FontAwesomeIcons.instagram),
                    iconSize: 30.0,
                  ),
                  IconButton(
                    onPressed: _makingPhoneCall,
                      icon: Icon(FontAwesomeIcons.squarePhone),
                      iconSize: 30.0
                  ),
                  // ElevatedButton(
                  //     onPressed: () async {
                  //       final call = Uri.parse('tel:+91 9830268966');
                  //       if (await canLaunchUrl(call)) {
                  //         launchUrl(call);
                  //       } else {
                  //         throw 'Could not launch $call';
                  //       }
                  //     },
                  //     child: const Text('Call'),
                  // )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
