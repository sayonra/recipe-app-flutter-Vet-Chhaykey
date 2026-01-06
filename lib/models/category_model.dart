class Category {
  final String id;
  final String category;               // name of category
  final String? categoryThumb;         // optional image URL
  final String? categoryDescription;   // optional description

  Category({
    required this.id,
    required this.category,
    this.categoryThumb,
    this.categoryDescription,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'].toString(),
      category: json['category'],
      categoryThumb: json['categoryThumb'],
      categoryDescription: json['categoryDescription'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'category': category,
        'categoryThumb': categoryThumb,
        'categoryDescription': categoryDescription,
      };
}
