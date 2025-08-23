
class StudentModel {
  int? id;
  String name;
  String mobileNo;
  String course;
  int totalFee;
  int paidFee;

  StudentModel({
    this.id,
    required this.name,
    required this.mobileNo,
    required this.course,
    required this.totalFee,
    required this.paidFee,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': this.id,
      'name': this.name,
      'mobileNo': this.mobileNo,
      'course': this.course,
      'totalFee': this.totalFee,
      'paidFee': this.paidFee,
    };
  }

  factory StudentModel.fromMap(Map<String, dynamic> map) {
    return StudentModel(
      id: map['id'] as int,
      name: map['name'] as String,
      mobileNo: map['mobileNo'] as String,
      course: map['course'] as String,
      totalFee: map['totalFee'] as int,
      paidFee: map['paidFee'] as int,
    );
  }
}
