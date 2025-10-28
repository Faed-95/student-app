
//import 'dart:io';
//import 'dart:typed_data';

import 'package:hive_flutter/hive_flutter.dart';
part 'student_details.g.dart';

@HiveType(typeId: 1)
class StudentDetails extends HiveObject{


@HiveField(0)
String name;
@HiveField(1)
int age;
@HiveField(2)
 String address;
@HiveField(3)
String? imagePath;




StudentDetails({
  required this.name,
  required this.age,
  required this.address,
  required this.imagePath,
  
});

}
