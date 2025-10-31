import 'package:flutter/material.dart';
import 'package:todo_app/utils/my_button.dart';

class DialogueBox extends StatelessWidget {
  final VoidCallback onSave;
  final TextEditingController toDoController;

  const DialogueBox({
    super.key,
    required this.onSave,
    required this.toDoController,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.cyan,
      content: SizedBox(
        height: 120,
        child: Column(
          children: [
            TextField(
              controller: toDoController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Add a new task",
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                MyButton(buttonName: "Add", onPressed: onSave),
                SizedBox(width: 25),
                MyButton(
                  buttonName: "Cancel",
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
