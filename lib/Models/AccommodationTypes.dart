
class Accommodationtypes {
  int ID;
  String AccomodationType;

  Accommodationtypes({
    //Key? key,
    required this.ID,
    required this.AccomodationType,
  });

  //: super(key: key);

  factory Accommodationtypes.fromJson(Map<String, dynamic> jsonData) {
    return Accommodationtypes(
      ID: jsonData['ID'],
      AccomodationType: jsonData['AccomodationType'],
    );
  }
}