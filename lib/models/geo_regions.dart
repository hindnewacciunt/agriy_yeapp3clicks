
class geo_regions {
  String gr1;
  String gr2;
  String gr3;
  String gr4;
  String gr5;
  String gr6;
  String gr7;
  String gr8;
  String gr9;
  String gr10;
  String gr11;

  geo_regions({
    required this. gr1,
    required this. gr2,
    required this. gr3,
    required this. gr4,
    required this. gr5,
    required this. gr6,
    required this. gr7,
    required this. gr8,
    required this. gr9,
    required this. gr10,
    required this. gr11,

  });

  factory geo_regions.fromJson(Map<String, dynamic> json) {
    return geo_regions(
      gr1: json['gr1'] as String,
      gr2: json['gr2'] as String,
      gr3: json['gr3'] as String,
      gr4: json['gr4'] as String,
      gr5: json['gr5'] as String,
      gr6: json['gr6'] as String,
      gr7: json['gr7'] as String,
      gr8: json['gr8'] as String,
      gr9: json['gr9'] as String,
      gr10: json['gr10'] as String,
      gr11: json['gr11'] as String,
    );
  }
}
