
class RoomTypesDropdown {
  int ID;
  int LodgeID;
  String RoomType;

  RoomTypesDropdown({
    //Key? key,
    required this.ID,
    required this.LodgeID,
    required this.RoomType,
  });

  //: super(key: key);

  factory RoomTypesDropdown.fromJson(Map<String, dynamic> jsonData) {
    return RoomTypesDropdown(
      ID: jsonData['ID'],
      LodgeID: jsonData['LodgeID'],
      RoomType: jsonData['RoomType'],
    );
  }
}