import 'package:cloud_firestore/cloud_firestore.dart';

Future addTask(String title, String description) async {

  await FirebaseFirestore.instance.collection("tasks").add({
    "title": title,
    "description": description,
    "date": DateTime.now(),
  });

}

Future deleteTask(String id) async {

  await FirebaseFirestore.instance
      .collection("tasks")
      .doc(id)
      .delete();

}

Future updateTask(String id, String title, String description) async {

  await FirebaseFirestore.instance
      .collection("tasks")
      .doc(id)
      .update({
        "title": title,
        "description": description,
      });

}