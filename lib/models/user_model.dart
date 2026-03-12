class UserModel {

  final String uid;
  final String email;

  UserModel({
    required this.uid,
    required this.email,
  });

  // Convertir de Firebase a objeto UserModel
  factory UserModel.fromMap(Map<String, dynamic> map, String documentId) {
    return UserModel(
      uid: documentId,
      email: map['email'] ?? '',
    );
  }

  // Convertir objeto a mapa para guardar en Firestore
  Map<String, dynamic> toMap() {
    return {
      'email': email,
    };
  }
}