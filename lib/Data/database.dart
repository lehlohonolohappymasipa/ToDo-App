import 'package:hive_ce/hive.dart';

class ToDoDatabase {
  List toDoList = [];

  //reference the hive box
  final _myBox = Hive.box('todo_box');

  //run this method if this is the first time ever opening the app
  void createInitialData() {
    toDoList = [
      ["Click on this to mark as done", false],
      ["slide left to delete", false],
    ];
  }

  //load the data from database
  void loadData() {
    toDoList = _myBox.get('TODOLIST');
  }

  //update the database
  void updateDatabase() {
    _myBox.put('TODOLIST', toDoList);
  }
}
