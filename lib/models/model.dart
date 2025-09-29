import 'package:flutter/material.dart';

class Model {
  final String name, image, description, category;
  final double rating;
  final int reviews, price;
  final List<Color> fcolor;
  List<String> sizes;
  bool isCheck;

  Model({
    required this.name,
    required this.image,
    required this.rating,
    required this.price,
    required this.reviews,
    required this.fcolor,
    required this.sizes,
    required this.description,
    required this.isCheck,
    required this.category,
  });
}

List<Model> fashionmodel = [
  Model(
    name: "Puma Black Shoes",
    image: "assets/images/p1.png",
    rating: 4.5,
    price: 120,
    reviews: 23,
    fcolor: [Colors.black, Colors.blue, Colors.grey],
    sizes: ["S", "M", "XL"],
    description:
        "This smart watch features a sleek design with a vibrant display, fitness tracking capabilities, and seamless smartphone integration.",
    isCheck: false,
    category: "Mens",
  ),
  Model(
    name: "Headphones",
    image: "assets/images/p2.png",
    rating: 4.0,
    price: 80,
    reviews: 15,
    fcolor: [Colors.red, Colors.black, Colors.white],
    sizes: ["S", "M", "L", "XL"],
    description:
        "Experience high-quality sound with these comfortable and stylish headphones, perfect for music lovers on the go.",
    isCheck: false,
    category: "Womens",
  ),
  Model(
    name: "Running Shoes",
    image: "assets/images/p3.png",
    rating: 4.8,
    price: 150,
    reviews: 30,
    fcolor: [Colors.green, Colors.blue, Colors.orange],
    sizes: ["S", "M", "L", ""], // empty size will be filtered out
    description:
        "These lightweight running shoes provide excellent support and cushioning for your daily runs and workouts.",
    isCheck: false,
    category: "Kids",
  ),
  Model(
    name: "Backpack",
    image: "assets/images/p4.png",
    rating: 4.3,
    price: 60,
    reviews: 12,
    fcolor: [Colors.brown, Colors.black, Colors.blue],
    sizes: ["S", "M", "L", "XL"],
    description:
        "A durable and spacious backpack designed for everyday use, featuring multiple compartments and comfortable straps.",
    isCheck: false,
    category: "Teens",
  ),
];
