import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:bila_shaka/models/modelz.dart';
import 'package:bila_shaka/components/constants.dart';
import 'package:url_launcher/url_launcher.dart';

class BeerDetails extends StatelessWidget {
  final Beer viewBeerDetails;

  BeerDetails({required this.viewBeerDetails});

  final crafterBeerUri = Uri.parse('https://www.bilashaka.ke/pages/shop-now');

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              width: double.infinity,
              height: 400.0,
              decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(viewBeerDetails.image),
                    fit: BoxFit.cover),
              ),
            ),
            DraggableScrollableSheet(
              initialChildSize: 0.40,
              minChildSize: 0.38,
              maxChildSize: 1.0,
              builder:
                  (BuildContext context, ScrollController scrollController) {
                return SingleChildScrollView(
                  controller: scrollController,
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(30.0),
                          topRight: Radius.circular(30.0),
                        ),
                        color: Colors.white),
                    child: Padding(
                      padding: EdgeInsets.all(15.0),
                      child: Column(
                        children: [
                          Text(
                            viewBeerDetails.name,
                            style: kTitleText,
                          ),
                          SizedBox(height: 15.0),
                          Text(
                            viewBeerDetails.descrip,
                            style: kDescripText,
                          ),
                          SizedBox(
                            height: 20.0,
                          ),
                          Text('Enjoy a 6 pack today.', style: kTitleText),
                          SizedBox(
                            height: 10.0,
                          ),
                          Container(
                            height: 350.0,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage(viewBeerDetails.image2),
                                  fit: BoxFit.cover),
                            ),
                          ),
                          SizedBox(
                            height: 30.0,
                          ),
                          GestureDetector(
                            onTap: () {
                              launchUrl(crafterBeerUri,mode: LaunchMode.externalApplication);
                            },
                            child: Container(
                              height: 50.0,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.black87,
                                borderRadius: BorderRadius.circular(30.0),
                              ),
                              child: Center(
                                child: Text(
                                  'Shop Now',
                                  style: kStyleButtonText,
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
