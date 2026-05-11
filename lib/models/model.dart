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
    required this.pics,
  });

  final String name;
  final String descrip;
  final List<Pic> pics;

  factory Beer.fromMap(Map<String, dynamic> json) => Beer(
        name: json["name"],
        descrip: json["descrip"],
        pics: List<Pic>.from(json["pics"].map((x) => Pic.fromMap(x))),
      );

  Map<String, dynamic> toMap() => {
        "name": name,
        "descrip": descrip,
        "pics": List<dynamic>.from(pics.map((x) => x.toMap())),
      };
}

class Pic {
  Pic({
    required this.image,
    required this.image2,
  });

  final String image;
  final String image2;

  factory Pic.fromMap(Map<String, dynamic> json) => Pic(
        image: json["image"] == null ? null : json["image"],
        image2: json["image2"] == null ? null : json["image2"],
      );

  Map<String, dynamic> toMap() => {
        "image": image == null ? null : image,
        "image2": image2 == null ? null : image2,
      };
}
