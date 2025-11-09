class MFSType {
  String name;
  int mfsId;
  String image;

  List<MFSType> mfsLists;

  // Constructor
  MFSType({
    required this.name,
    required this.mfsId,
    required this.image,
    List<MFSType>?
        mfsLists, // Optional parameter for initializing the friends list
  }) : mfsLists = mfsLists ?? <MFSType>[];
}
