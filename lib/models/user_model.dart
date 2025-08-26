class UserModel {
  final String uid;
  final String email;
  final String displayName;
  final String avatarUrl;

  UserModel({
    required this.uid,
    required this.email,
    required this.displayName,
    required this.avatarUrl,
  });

  // Factory constructor to create a UserModel from a Firestore document
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid'] as String,
      email: json['email'] as String,
      displayName: json['displayName'] as String,
      avatarUrl: json['avatarUrl'] as String,
    );
  }

  // Method to convert a UserModel instance to a map for Firestore
  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'displayName': displayName,
      'avatarUrl': avatarUrl,
    };
  }
}
