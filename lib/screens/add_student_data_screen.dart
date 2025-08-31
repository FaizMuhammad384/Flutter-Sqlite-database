import 'package:flutter/material.dart';
import 'package:flutter_sqlite/db_helper/database_helper.dart';
import 'package:flutter_sqlite/models/student_model.dart';
import 'package:flutter_sqlite/screens/student_lists_screen.dart';
import 'package:flutter_sqlite/widgets/custom_text_field.dart';
import 'package:flutter_sqlite/widgets/my_btn.dart';

class AddStudentDataScreen extends StatefulWidget {
  AddStudentDataScreen({super.key});

  @override
  State<AddStudentDataScreen> createState() => _AddStudentDataScreenState();
}

class _AddStudentDataScreenState extends State<AddStudentDataScreen> {
  final addUsersFormKey = GlobalKey<FormState>();

  late DataBaseHelper dataBaseHelper;

  // variable to get value from text field
  var name, mobileNo, course, totalFee, paidFee;

  // initial value of course
  String initialValue = "Flutter";
  var items = ["Flutter", "Web Development", "Generative Ai"];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    dataBaseHelper = DataBaseHelper();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Student"),
        automaticallyImplyLeading: false,
      ),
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

                // CustomTextField(
                //   hintText: "Course",
                //   textInputType: TextInputType.text,
                //   validator: (value) {
                //     if (value == null || value.isEmpty) {
                //       return "Enter your course";
                //     }
                //     course = value;
                //     return null;
                //   },
                // ),
                DropdownButtonFormField<String>(
                  value: initialValue,
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: BorderSide(
                        color: Colors.grey.shade400,
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: BorderSide(
                        color: Colors.grey.shade400,
                        width: 1,
                      ),
                    ),
                    contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
                  ),
                  items: items.map((String item) {
                    return DropdownMenuItem<String>(
                      value: item,
                      child: Text(
                        item,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      initialValue = newValue!;
                    });
                  },
                ),

                /// course dropdown button
                // DropdownButton(
                //   isExpanded: true,
                //   value: initialValue,
                //   borderRadius: BorderRadius.circular(8),
                //   underline: Container(
                //     decoration: BoxDecoration(
                //       border: Border.all()
                //     ),
                //   ),
                //   items: items.map((value) {
                //     return DropdownMenuItem(value: value, child: Text(value));
                //   }).toList(),
                //   onChanged: (value) {
                //     setState(() {
                //       initialValue = value.toString();
                //     });
                //   },
                //   // items: [
                //   //   DropdownMenuItem(value: "Flutter", child: Text("Flutter")),
                //   //   DropdownMenuItem(
                //   //     value: "Web Developer",
                //   //     child: Text("Web Development"),
                //   //   ),
                //   //   DropdownMenuItem(
                //   //     value: "Generative Ai",
                //   //     child: Text("Generative Ai"),
                //   //   ),
                //   // ],
                // ),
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
                        // course: course,
                        course: initialValue,
                        totalFee: int.parse(totalFee),
                        paidFee: int.parse(paidFee),
                      );
                      dataBaseHelper.insertData(studentModel);
                    }
                  },
                ),
                MyBtn(
                  text: "View All",
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => StudentListsScreen(),
                      ),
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
