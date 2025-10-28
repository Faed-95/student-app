import 'dart:io';
import 'package:flutter/material.dart';
//import 'package:student_app/model/general_box.dart';
//import 'package:hive_flutter/hive_flutter.dart';
import '../add_screen.dart';
import '../model/student_details.dart';

class DetailsPage extends StatelessWidget {
  final StudentDetails student;
  const DetailsPage({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(student.name)),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: FileImage(File(student.imagePath as String)),
            ),
            SizedBox(height: 20),
            Text("Name: ${student.name}"),
            Text("Age: ${student.age}"),
            Text("Address: ${student.address}"),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    // Edit student
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AddPage(student: student),
                        
                      ),
                      
                    );
                  },
                  icon: Icon(Icons.edit),
                  label: Text("Edit"),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    
                    student.delete();
                    
                    Navigator.pop(context); // back to list
                  },
                  icon: Icon(Icons.delete),
                  label: Text("Delete"),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}