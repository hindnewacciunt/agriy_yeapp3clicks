
class Item_Details {
  String id1;
  String id2;
  String id4;
  String id5;

  Item_Details({
    required this.id1,
    required this.id2,
    required this.id4,
    required this.id5,
  });

  factory Item_Details.fromJson(Map<String, dynamic> json) {
    return Item_Details(
      id1: json['id1'] as String,
      id2: json['id2'] as String,
      id4: json['e5'] as String,
      id5: json['id4'] as String,
    );
  }
}
