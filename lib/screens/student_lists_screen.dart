import 'package:flutter/material.dart';
import 'package:flutter_sqlite/db_helper/database_helper.dart';
import 'package:flutter_sqlite/models/student_model.dart';
import 'package:flutter_sqlite/screens/update_student_data_screen.dart';
import 'package:flutter_sqlite/utils/delete_dialogue.dart';

class StudentListsScreen extends StatefulWidget {
  const StudentListsScreen({super.key});

  @override
  State<StudentListsScreen> createState() => _StudentListsScreenState();
}

class _StudentListsScreenState extends State<StudentListsScreen> {
  late DataBaseHelper dataBaseHelper;
  late Future<List<StudentModel>> studentsList;

  @override
  void initState() {
    super.initState();
    dataBaseHelper = DataBaseHelper();
    loadStudentsData();
  }

  loadStudentsData() async {
    studentsList = dataBaseHelper.getStudents();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Users List"),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
      ),
      body: FutureBuilder(
        future: studentsList,
        builder:
            (BuildContext context, AsyncSnapshot<List<StudentModel>> snapshot) {
              if (snapshot.data == null) {
                return Center(child: CircularProgressIndicator());
              }

              if (snapshot.data!.isEmpty) {
                return Center(child: Text("No Records Found"));
              }

              return ListView.builder(
                itemCount: snapshot.data!.length,
                itemBuilder: (context, index) {
                  var student = snapshot.data![index];
                  return Card(
                    margin: EdgeInsets.only(top: 10, left: 10, right: 10),
                    color: Colors.deepPurple,
                    child: Padding(
                      padding: const EdgeInsets.all(14.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Name      : ${student.name}",
                            style: TextStyle(color: Colors.white),
                          ),
                          Text(
                            "Mobile No : ${student.mobileNo}",
                            style: TextStyle(color: Colors.white),
                          ),
                          Text(
                            "Course    : ${student.course}",
                            style: TextStyle(color: Colors.white),
                          ),
                          Text(
                            "Total Fee : ${student.totalFee}",
                            style: TextStyle(color: Colors.white),
                          ),
                          Text(
                            "Fee Paid  : ${student.paidFee}",
                            style: TextStyle(color: Colors.white),
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              IconButton(
                                onPressed: () async {
                                  bool? updated = await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          UpdateStudentDataScreen(
                                            studentModel: student,
                                          ),
                                    ),
                                  );

                                  if (updated != null && updated) {
                                    setState(() {
                                      loadStudentsData();
                                    });
                                  }
                                },
                                icon: Icon(Icons.edit, color: Colors.white),
                              ),
                              IconButton(
                                onPressed: () async {
                                  DeleteDialogueBox(
                                    context: context,
                                    // id: student.id!,
                                    onPressed: () async {
                                      await dataBaseHelper
                                          .deleteStudent(student.id!)
                                          .then((value) {
                                            print("Record deleted");
                                          })
                                          .catchError((error) {
                                            print("Record Not Deleted");
                                          });
                                      setState(() {});
                                      Navigator.pop(context);
                                      loadStudentsData();
                                    },
                                  );
                                },
                                icon: Icon(Icons.delete, color: Colors.red),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
      ),
    );
  }
}
