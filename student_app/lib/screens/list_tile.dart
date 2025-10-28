import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:student_app/model/student_details.dart';
//import 'package:student_app/screens/all_details.dart';

class StudentTile extends StatelessWidget {
  final StudentDetails student;
  final VoidCallback? onTap;
  const StudentTile({super.key,required this.student,this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: 25,
        backgroundImage: FileImage(File(student.imagePath as String)),
      ),
      title: Text(student.name),
      subtitle: Text(student.age.toString()),
      onTap: onTap,
       
    );
  }
}