import 'package:flutter/material.dart';

class ProductModel {
  final String name;
  final String image;
  final double price;
  final String tag;// "BEST SELLER" / "BEST CHOICE"
  final List<Color> colors;

  ProductModel({
    required this.name,
    required this.image,
    required this.price,
    required this.tag,
    this.colors = const [Colors.blue, Colors.grey],
  });
}

final List<ProductModel> popularShoes = [
  ProductModel(
    name: 'Nike Jordan',
    image: 'assets/images/home/shoe_4.png',
    price: 493.00,
    tag: 'BEST SELLER',
    colors: [Colors.yellow, Colors.teal],
  ),
  ProductModel(
    name: 'Nike Air Max',
    image: 'assets/images/home/shoe_5.png',
    price: 897.99,
    tag: 'BEST SELLER',
    colors: [Colors.lightBlue, Colors.blueGrey],
  ),
];

final List<ProductModel> newArrivals = [
  ProductModel(
    name: 'Nike Air Jordan',
    image: 'assets/images/home/shoe_6.png',
    price: 849.69,
    tag: 'BEST CHOICE',
    colors: [Colors.blue, Colors.orange],
  ),
];