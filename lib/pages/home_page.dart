import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/Data/database.dart';
import 'package:todo_app/providers/theme_provider.dart';
import 'package:todo_app/theme/theme_data.dart';
import 'package:todo_app/utils/dialogue_box.dart';
import 'package:todo_app/utils/todo_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  //reference the hive box
  final myBox = Hive.box('todo_box');
  ToDoDatabase db = ToDoDatabase();

  //initialise state
  @override
  void initState() {
    //if this is the first time ever opening the app, then create default data
    if (myBox.get('TODOLIST') == null) {
      db.createInitialData();
    } else {
      //there already exists data
      db.loadData();
    }
    super.initState();
  }

  //text controller
  final TextEditingController _toDoController = TextEditingController();

  //checkbox changed
  void checkBoxChanged(bool? value, int index) {
    setState(() {
      db.toDoList[index][1] = value;
    });
    db.updateDatabase();
  }

  //Add new task
  void createNewTask() {
    showDialog(
      context: context,
      builder: (context) {
        return DialogueBox(toDoController: _toDoController, onSave: addTask);
      },
    );
    db.updateDatabase();
  }

  // Add task to the list
  void addTask() {
    setState(() {
      db.toDoList.add([_toDoController.text, false]);
      _toDoController.clear();
    });
    Navigator.of(context).pop();
    db.updateDatabase();
  }

  //delete task
  void deleteTask(int index) {
    setState(() {
      db.toDoList.removeAt(index);
    });
    db.updateDatabase();
  }

  @override
  Widget build(BuildContext context) {
    // Obtain the current theme from ThemeProvider
    final themeProvider = Provider.of<ThemeProvider>(context);
    bool isLightMode = themeProvider.themeData == lightMode;
    final cs = Theme.of(context).colorScheme;

    return Consumer<ThemeProvider>(
      builder: (context, value, child) => Scaffold(
        backgroundColor: cs.background,
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              print("Button Pressed");
              value.toggleTheme();
            },
            icon: isLightMode
                ? Icon(Icons.light_mode_rounded)
                : Icon(Icons.dark_mode_rounded),
          ),
          title: Text('TO DO'),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: createNewTask,
          child: Icon(Icons.add),
        ),
        body: ListView.builder(
          itemCount: db.toDoList.length,
          itemBuilder: (context, index) {
            return ToDoTile(
              deleteFunction: (context) => deleteTask(index),
              taskName: db.toDoList[index][0],
              taskCompleted: db.toDoList[index][1],
              onChanged: (bool? value) {
                checkBoxChanged(value, index);
              },
            );
          },
        ),
      ),
    );
  }
}
