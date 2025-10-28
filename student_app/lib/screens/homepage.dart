import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:student_app/add_screen.dart';
import 'package:student_app/screens/all_details.dart';
import 'package:student_app/screens/list_tile.dart';
import '../model/student_details.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Box<StudentDetails> studentBox = Hive.box<StudentDetails>(
    'studentDetails',
  );
  String searchQuery="";


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Student List'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (ctx) => AddPage()),
          );
        },
        child: Icon(Icons.add),
      ),

      body: ValueListenableBuilder(
        valueListenable: studentBox.listenable(),
        builder: (context, Box<StudentDetails> box, _) {
          final students = box.values.toList();

          final filteredList =students.where((student){
            final nameLowered=student.name.toLowerCase();
            final queryLowered=searchQuery.toLowerCase();

            return nameLowered.contains(queryLowered); }).toList();
          

          if (students.isEmpty) {
            return const Center(child: Text("No data added"));
          }
          return Column(
            children: [
               Padding(
                padding: const EdgeInsets.all(10),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search by name ',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value;
                    });
                  },
                ),
              ),
              
              Expanded(
                child: ListView.builder(
                  itemCount: filteredList.length,
                  itemBuilder: (context, index) {
                    final student = filteredList[index];
                    return StudentTile(
                      student: student,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailsPage(student: student),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
