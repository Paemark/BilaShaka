// To parse this JSON data, do
//
//     final beer = beerFromMap(jsonString);

import 'dart:convert';

List<Beer> beerFromMap(String str) =>
    List<Beer>.from(json.decode(str).map((x) => Beer.fromMap(x)));

String beerToMap(List<Beer> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toMap())));

class Beer {
  Beer({
    required this.name,
    required this.descrip,
    required this.image,
    required this.image2,
  });

  final String name;
  final String descrip;
  final String image;
  final String image2;

  factory Beer.fromMap(Map<String, dynamic> json) => Beer(
        name: json["name"],
        descrip: json["descrip"],
        image: json["image"],
        image2: json["image2"],
      );

  Map<String, dynamic> toMap() => {
        "name": name,
        "descrip": descrip,
        "image": image,
        "image2": image2,
      };
}
