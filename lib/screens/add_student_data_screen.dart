import 'package:flutter/material.dart';
import 'package:flutter_sqlite/db_helper/database_helper.dart';
import 'package:flutter_sqlite/models/student_model.dart';
import 'package:flutter_sqlite/screens/student_lists_screen.dart';
import 'package:flutter_sqlite/widgets/custom_text_field.dart';
import 'package:flutter_sqlite/widgets/my_btn.dart';
// import 'package:fluttertoast/fluttertoast.dart';

class AddStudentDataScreen extends StatefulWidget {
  AddStudentDataScreen({super.key});

  @override
  State<AddStudentDataScreen> createState() => _AddStudentDataScreenState();
}

class _AddStudentDataScreenState extends State<AddStudentDataScreen> {
  final addUsersFormKey = GlobalKey<FormState>();

  late DataBaseHelper dataBaseHelper;

  // variable to get value from text field
  var name,mobileNo,course,totalFee,paidFee;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    dataBaseHelper = DataBaseHelper();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Student"), automaticallyImplyLeading: false),
      body: Padding(
        padding: const EdgeInsets.all(22.0),
        child: SingleChildScrollView(
          child: Form(
            key: addUsersFormKey,
            child: Column(
              spacing: 16,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomTextField(
                  hintText: "Name",
                  textInputType: TextInputType.text,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter your name";
                    }
                    name = value;
                    return null;
                  },
                ),
                CustomTextField(
                  hintText: "Mobile No",
                  textInputType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter your mobile no";
                    }
                    mobileNo = value;
                    return null;
                  },
                ),
                CustomTextField(
                  hintText: "Course",
                  textInputType: TextInputType.text,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter your course";
                    }
                    course = value;
                    return null;
                  },
                ),
                CustomTextField(
                  hintText: "Total Fee",
                  textInputType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter total fee";
                    }
                    totalFee = value;
                    return null;
                  },
                ),
                CustomTextField(
                  hintText: "Paid Fee",
                  textInputType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter paid fee";
                    }
                    paidFee = value;
                    return null;
                  },
                ),
                SizedBox(height: 40),
                MyBtn(
                  text: "Save",
                  onPressed: () {
                    if (addUsersFormKey.currentState!.validate()) {

                      StudentModel studentModel = StudentModel(
                          name: name,
                          mobileNo: mobileNo,
                          course: course,
                          totalFee: int.parse(totalFee),
                          paidFee: int.parse(paidFee),
                      );

                      dataBaseHelper.insertData(studentModel).then((value){
                        print("value : ${value}");
                        print("Data added");
                        // Fluttertoast.showToast(msg: "Data added Successfully");
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => StudentListsScreen(),
                          ),
                        );

                      }).catchError((error){
                        print("Error : ${error}");
                      });
                    }
                  },
                ),
                MyBtn(
                  text: "View All",
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => StudentListsScreen()),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
