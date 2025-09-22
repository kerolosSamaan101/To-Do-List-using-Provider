import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do_list/task.dart';
import 'package:to_do_list/tasksList.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => Taskslist(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController control = TextEditingController();

  bool flag = false;
  @override
  Widget build(BuildContext context) {
    final tsk = Provider.of<Taskslist>(context, listen: true);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "TO-DO-List",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(5),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: control,
                    decoration: InputDecoration(
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10)),
                        labelText: "Enter The Task"),
                  ),
                ),
                SizedBox(
                  width: 5,
                ),
                ElevatedButton(
                    onPressed: () {
                      Provider.of<Taskslist>(context, listen: false)
                          .addTask(control.text);

                      setState(() {
                        control.text = "";
                      });
                    },
                    child: Text(
                      "Add",
                      style: TextStyle(color: Colors.black),
                    )),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
                itemCount: tsk.tasks.length,
                itemBuilder: (context, index) {
                  final t = tsk.tasks[index];

                  return SizedBox(
                    height: 40,
                    child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => secondPage(
                                str: t,
                                i: index,
                                tsk: tsk,
                              ),
                            ),
                          );
                        },
                        style: ButtonStyle(
                          backgroundColor:
                              WidgetStateProperty.all(Colors.amberAccent),
                        ),
                        child: Row(
                          children: [
                            Consumer(builder: (context, tsk, child) {
                              return Text(
                                t,
                                style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black),
                              );
                            }),
                            Spacer(),
                            Icon(
                              Icons.arrow_forward,
                              color: Colors.black,
                              size: 30,
                            )
                          ],
                        )),
                  );
                }),
          )
        ],
      ),
    );
  }
}
