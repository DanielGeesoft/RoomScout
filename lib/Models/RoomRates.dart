
class RoomRates {
  int ID;
  int LodgeID;
  String RoomType;
  String RateAmount;
  String RoomDecription;
  String RoomsAvailable;

  RoomRates({
    //Key? key,
    required this.ID,
    required this.LodgeID,
    required this.RoomType,
    required this.RateAmount,
    required this.RoomDecription,
    required this.RoomsAvailable,
  });

  //: super(key: key);

  factory RoomRates.fromJson(Map<String, dynamic> jsonData) {
    return RoomRates(
      ID: jsonData['ID'],
      LodgeID: jsonData['LodgeID'],
      RoomType: jsonData['RoomType'],
      RateAmount: jsonData['RateAmount'],
      RoomDecription: jsonData['RoomDecription'],
      RoomsAvailable: jsonData['RoomsAvailable'],
    );
  }
}