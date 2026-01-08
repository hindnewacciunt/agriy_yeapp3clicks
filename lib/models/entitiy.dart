
class Entitiy {
  String e1;
  String e2;
  String e5;
  String e7;

  Entitiy({
    required this.e1,
    required this.e2,
    required this.e5,
    required this.e7,
  });

  factory Entitiy.fromJson(Map<String, dynamic> json) {
    return Entitiy(
      e1: json['e1'] as String,
      e2: json['e2'] as String,
      e5: json['e5'] as String,
      e7: json['e7'] as String,
    );
  }
}
