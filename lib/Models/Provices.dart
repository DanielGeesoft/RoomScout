
class Provinces {
  int ID;
  String Province;

  Provinces({
    //Key? key,
    required this.ID,
    required this.Province,
  });

  //: super(key: key);

  factory Provinces.fromJson(Map<String, dynamic> jsonData) {
    return Provinces(
      ID: jsonData['ID'],
      Province: jsonData['Province'],
    );
  }
}