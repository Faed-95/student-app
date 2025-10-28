import 'dart:io';
//import 'dart:typed_data';

import 'package:flutter/material.dart';
//import 'package:flutter/widgets.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:student_app/model/student_details.dart';
//import 'package:student_app/screens/homepage.dart';

class AddPage extends StatefulWidget {
  final StudentDetails? student;
  const AddPage({super.key, this.student});

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final addressController = TextEditingController();
  

  File? imageFile;

  @override
  void initState() {
    super.initState();

    if (widget.student != null) {
      nameController.text = widget.student!.name;
      ageController.text = widget.student!.age.toString();
      addressController.text = widget.student!.address;

      imageFile = File(widget.student!.imagePath as String);
    }
  }

  void pickImage() async {
    final picker = ImagePicker();
    var image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        imageFile = File(image.path);
      });
    }
  }

  void saveDetails() async {
    if (!formKey.currentState!.validate() || imageFile == null) return;

    if (widget.student == null) {
      final student = StudentDetails(
        name: nameController.text,
        age: int.parse(ageController.text),
        address: addressController.text,
        imagePath: imageFile!.path,
        
      );
      await Hive.box<StudentDetails>("studentDetails").add(student);
      Navigator.of(context).pop();
    } else {
      widget.student!
        ..name = nameController.text
        ..age = int.parse(ageController.text)
        ..address = addressController.text
        ..imagePath = imageFile!.path
      
        ..save();
    }
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.student == null ? "Add Student" : 'Edit Data'),
      ),

      body: Container(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                GestureDetector(
                  onTap: pickImage,
                  child: CircleAvatar(
                    radius: 60,
                    backgroundImage: imageFile != null
                        ? FileImage(imageFile!)
                        : null,
                    child: imageFile == null ? Icon(Icons.add_a_photo,size: 50,) : null,
                  ),
                ),
                TextFormField(
                  controller: nameController,
                  decoration: InputDecoration(hintText: 'Enter your Name'),
                  validator: (value) => value!.isEmpty ? 'Enter Name' : null,
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: ageController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(hintText: "Enter your age"),
                  validator: (value) => value!.isEmpty ? 'Enter Age' : null,
                ),
                SizedBox(height: 10),
                TextFormField(
                  validator: (value) => value!.isEmpty ? 'Enter Address' : null,
                  controller: addressController,
                  decoration: InputDecoration(hintText: "Enter your address"),
                ),
                SizedBox(height: 10),
              
                SizedBox(height: 10),

                ElevatedButton(
                  onPressed: () {
                    saveDetails();
                  },
                  child: Text(
                    widget.student == null ? "Add Student" : "Save Details",
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
