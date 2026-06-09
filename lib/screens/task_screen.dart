import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';

class TaskScreen extends StatelessWidget {

  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {

    final taskProvider = Provider.of<TaskProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Provider Task App"),
        centerTitle: true,
      ),

      body: Column(
        children: [

          // INPUT BOX
          Padding(
            padding: EdgeInsets.all(10),
            child: Row(
              children: [

                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: "Enter Task",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),

                SizedBox(width: 10),

                ElevatedButton(
                  onPressed: () {
                    taskProvider.addTask(controller.text);
                    controller.clear();
                  },
                  child: Text("Add"),
                )
              ],
            ),
          ),

          // TASK LIST
          Expanded(
            child: ListView.builder(
              itemCount: taskProvider.tasks.length,

              itemBuilder: (context, index) {

                final task = taskProvider.tasks[index];

                return AnimatedContainer(
                  duration: Duration(milliseconds: 300),

                  child: Card(
                    child: ListTile(

                      leading: Checkbox(
                        value: task.isDone,
                        onChanged: (_) {
                          taskProvider.toggleTask(index);
                        },
                      ),

                      title: Text(
                        task.title,
                        style: TextStyle(
                          decoration: task.isDone
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),

                      trailing: IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          taskProvider.deleteTask(index);
                        },
                      ),
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}