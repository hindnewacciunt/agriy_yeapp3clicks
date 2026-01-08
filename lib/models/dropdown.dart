class CategoryData {
  String gr1;
  String gr2;
  CategoryData({required this.gr1, required this.gr2});
  factory CategoryData.fromJson(Map<String, dynamic> json) {
    return new CategoryData(
      gr1: json['category_id'],
      gr2: json['category_name'],
    );
  }
}