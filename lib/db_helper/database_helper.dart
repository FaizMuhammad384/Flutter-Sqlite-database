import 'package:flutter_sqlite/models/student_model.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DataBaseHelper {

  // instance of database from package of sqf lite database
  static Database? database;

  // get database if created other wise create database
  Future<Database?> get db async {
    if (database != null) {
      return database;
    }
    database = await initDatabase();
    return database;
  }

  // initialize database
  initDatabase() async {
    var documentDirectPath = await getApplicationDocumentsDirectory();
    var path = join(documentDirectPath.path, "sqflite_database");
    var openData = await openDatabase(path,version: 1,onCreate: _onCreate);
    return openData;
  }

  // create table with key and attributes in database
  _onCreate(Database db,int version) async {
    await db.execute(
      '''
      CREATE TABLE studentsRecord (
      id INTEGER PRIMARY KEY AUTOINCREMENT, 
      name TEXT NOT NULL,
      mobileNo TEXT NOT NULL,
      course TEXT NOT NULL,
      totalFee INTEGER,
      paidFee INTEGER
      )
      '''
    );
  }

 // insert data into table
 Future<StudentModel> insertData(StudentModel studentModel) async {
    var dbClient = await db;
    dbClient!.insert("studentsRecord", studentModel.toMap());
    return studentModel;
 }

 // get students data form table
 Future<List<StudentModel>> getStudents () async {
    var dbClient = await db;
    final List<Map<String,Object?>> queryResult = await dbClient!.query("studentsRecord");
    var studentModel = queryResult.map((e) => StudentModel.fromMap(e)).toList();
    return studentModel;
 }

 // delete student record
 Future<int> deleteStudent(int id) async {
    var dbClient = await db;
    var result = dbClient!.delete("studentsRecord",
        where: "id = ?",
        whereArgs: [id],
    );
    return result;
 }
 
 // update student record
 Future<int> updateStudent(StudentModel studentModel) async {
    var dbClient = await db;
    var result = dbClient!.update(
      "studentsRecord",
      studentModel.toMap(),
      where: "id = ?",
      whereArgs: [studentModel.id],
    );
    await Future.delayed(Duration(seconds: 1));
    return result;
  }

}

