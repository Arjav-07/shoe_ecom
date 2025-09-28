class Model {
  final String name, image, description, category;
  final double rating;
  final int reviews, price;
  List<String> fcolor;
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
    name: "Smart Watch",
    image: "assets/images/p1.jpg",
    rating: 4.5,
    price: 120,
    reviews: 23,
    fcolor: ["Black", "White", "Yellow", "Blue"],
    sizes: ["S", "M", "L", "XL"],
    description:
        "This smart watch features a sleek design with a vibrant display, fitness tracking capabilities, and seamless smartphone integration.",
    isCheck: false,
    category: "Electronics",
  ),
  Model(
    name: "Headphones",
    image: "assets/images/p2.jpg",
    rating: 4.0,
    price: 80,
    reviews: 15,
    fcolor: ["Red", "Black", "White"],
    sizes: ["One Size"],
    description:
        "Experience high-quality sound with these comfortable and stylish headphones, perfect for music lovers on the go.",
    isCheck: false,
    category: "Electronics",
  ),
  Model(
    name: "Running Shoes",
    image: "assets/images/p3.jpg",
    rating: 4.8,
    price: 150,
    reviews: 30,
    fcolor: ["Blue", "Green", "Black"],
    sizes: ["7", "8", "9", "10", "11"],
    description:
        "These lightweight running shoes provide excellent support and cushioning for your daily runs and workouts.",
    isCheck: false,
    category: "Fashion",
  ),
  Model(
    name: "Backpack",
    image: "assets/images/p4.jpg",
    rating: 4.3,
    price: 60,
    reviews: 12,
    fcolor: ["Gray", "Black", "Navy"],
    sizes: ["One Size"],
    description:
        "A durable and spacious backpack designed for everyday use, featuring multiple compartments and comfortable straps.",
    isCheck: false,
    category: "Fashion",
  ),
];
