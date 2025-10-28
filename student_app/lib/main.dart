import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
//import 'package:student_app/model/general_box.dart';

import 'package:student_app/model/student_details.dart';

import 'package:student_app/screens/homepage.dart';

void main()async{
  WidgetsFlutterBinding.ensureInitialized();

  
  String studentDetails= "studentDetails";
  await Hive.initFlutter();
   Hive.registerAdapter(StudentDetailsAdapter());
    await Hive.openBox<StudentDetails>(studentDetails);

  
  
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:HomePage(),
    );
  }
}