import 'package:bila_shaka/components/constants.dart';
import 'package:bila_shaka/screens/beer_details.dart';
import 'package:bila_shaka/screens/my_drawer.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:bila_shaka/models/modelz.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class BeerProducts extends StatelessWidget {
  Future<List<Beer>> fetchBeer(BuildContext context) async {
    final jsonString = await DefaultAssetBundle.of(context)
        .loadString('assets/bateleur2.json');
    return beerFromMap(jsonString);
  }

  Future<void> _makingPhoneCall() async {
    var url = Uri.parse("+2540774888888");
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    var widthContain = MediaQuery.of(context).size.width;
    var heightContain = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.black87),
        backgroundColor: Color(0xFF37C8DF),
        title: Center(
          child: Text(
            'Our Products',
            style: GoogleFonts.ubuntu(fontSize: 23.0, color: Color(0xFF003e42)),
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () async {
              final email = Uri(
                scheme: 'mailto',
                path: 'hello@mayers.co.ke',
                query: 'subject=Hello&',
              );
              if (await canLaunchUrl(email)) {
                launchUrl(email);
              } else {
                throw 'Could not launch $email';
              }
            },
            child: Text('Email Us', style: TextStyle(color: Color(0xffc89a2b))),
            style: ButtonStyle(backgroundColor: MaterialStatePropertyAll<Color>(Color(0xff004d53))),
          ),
        ],
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 10.0),
            Expanded(
              child: FutureBuilder(
                future: fetchBeer(context),
                builder: (context, AsyncSnapshot snapshot) {
                  if (snapshot.hasData) {
                    return ListView.builder(
                      scrollDirection: Axis.vertical,
                      itemCount: snapshot.data?.length,
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        Beer product = snapshot.data[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => BeerDetails(
                                  viewBeerDetails: product,
                                ),
                              ),
                            );
                          },
                          child: Card(
                            child: Row(
                              children: [
                                Container(
                                  height: heightContain * 0.15,
                                  width: widthContain * 0.3,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10.0),
                                    image: DecorationImage(
                                      image: AssetImage(product.image),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 10.0,
                                ),
                                Text(
                                  product.name,
                                  style: kCardText,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  }
                  return Center(child: CircularProgressIndicator());
                },
              ),
            )
          ],
        ),
      ),
      drawer: MyDrawer(),
    );
  }
}
