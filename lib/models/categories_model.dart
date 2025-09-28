class CategoryModel {
  final String name;
  final String image;

  CategoryModel({required this.name, required this.image});
}

// Sample categories
List<CategoryModel> categories = [
  CategoryModel(name: "Mens", image: "assets/images/men1.jpg"),
  CategoryModel(name: "Woman", image: "assets/images/woman2.png"),
  CategoryModel(name: "Teens", image: "assets/images/teen.png"),
  CategoryModel(name: "Kids", image: "assets/images/kids.png"),
  CategoryModel(name: "Baby", image: "assets/images/baby.png"),
];
