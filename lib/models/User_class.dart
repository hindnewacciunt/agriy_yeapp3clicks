class Photo {
  int? u1;
  String? u2;
  String? u5;
  String? u3;
  String? u6;
  String? u7;

  Photo({
    required this.u1,
    required this.u2,
    required this.u3,
    required this.u5,
    required this.u6,
    required this.u7,
  });

  factory Photo.fromJSON(Map<String, dynamic> map) {
    return Photo(
      u1: map['u1'],
      u2: map['u2'],
      u3: map['u3'],
      u5: map['u5'],
      u6: map['u6'],
      u7: map['u7'],
    );
  }
}