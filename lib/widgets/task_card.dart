import 'package:flutter/material.dart';

class TaskCard extends StatelessWidget {

  final String title;
  final String description;
  final DateTime date;
  final VoidCallback onEdit;

  const TaskCard({
    required this.title,
    required this.description,
    required this.date,
    required this.onEdit
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),

      child: ListTile(

        leading: Icon(Icons.task),

        title: Text(title),

        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(description),

            SizedBox(height: 5),

            Text(
              date.toString(),
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey
              ),
            )
          ],
        ),

        trailing: IconButton(
          icon: Icon(Icons.edit),
          onPressed: onEdit,
        ),
      ),
    );
  }
}