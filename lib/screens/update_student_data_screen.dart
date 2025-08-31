import 'package:flutter/material.dart';
import 'package:flutter_sqlite/db_helper/database_helper.dart';
import 'package:flutter_sqlite/models/student_model.dart';
import 'package:flutter_sqlite/widgets/custom_text_field.dart';
import 'package:flutter_sqlite/widgets/my_btn.dart';

class UpdateStudentDataScreen extends StatefulWidget {
  UpdateStudentDataScreen({super.key, required this.studentModel});

  final StudentModel studentModel;

  @override
  State<UpdateStudentDataScreen> createState() =>
      _UpdateStudentDataScreenState();
}

class _UpdateStudentDataScreenState extends State<UpdateStudentDataScreen> {
  final updateUserFormKey = GlobalKey<FormState>();

  // variable to get value from text field
  var name, mobileNo, totalFee, paidFee;

  // initial value of course
  String initialValue = "Flutter";
  var items = ["Flutter", "Web Development", "Generative Ai"];
  final DataBaseHelper dataBaseHelper = DataBaseHelper();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Update Student"),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(22.0),
        child: SingleChildScrollView(
          child: Form(
            key: updateUserFormKey,
            child: Column(
              spacing: 20,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomTextField(
                  hintText: "Name",
                  initialValue: widget.studentModel.name,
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
                  initialValue: widget.studentModel.mobileNo,
                  textInputType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter your mobile no";
                    }
                    mobileNo = value;
                    return null;
                  },
                ),
                DropdownButton(
                  isExpanded: true,
                  value: initialValue,
                  items: items.map((value) {
                    return DropdownMenuItem(value: value, child: Text(value));
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      initialValue = value.toString();
                    });
                  },
                ),

                CustomTextField(
                  hintText: "Total Fee",
                  initialValue: widget.studentModel.totalFee.toString(),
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
                  initialValue: widget.studentModel.paidFee.toString(),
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
                  text: "Update",
                  onPressed: () async {
                    if (updateUserFormKey.currentState!.validate()) {
                      StudentModel studentModel = StudentModel(
                        id: widget.studentModel.id,
                        name: name,
                        mobileNo: mobileNo,
                        course: initialValue,
                        totalFee: int.parse(totalFee),
                        paidFee: int.parse(paidFee),
                      );

                      var result = await dataBaseHelper.updateStudent(
                        studentModel,
                      );

                      if (result > 0) {
                        Navigator.of(context).pop(true);
                      } else {
                        print("error occurred");
                      }
                    }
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
