
class LodgeGallery {
  int ID;
  int LodgeID;
  String GalleryImage;

  LodgeGallery({
    //Key? key,
    required this.ID,
    required this.LodgeID,
    required this.GalleryImage,
  });

  //: super(key: key);

  factory LodgeGallery.fromJson(Map<String, dynamic> jsonData) {
    return LodgeGallery(
      ID: jsonData['ID'],
      LodgeID: jsonData['LodgeID'],
      GalleryImage: jsonData['GalleryImage'],
    );
  }
}