import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'components/SizedBox.dart';
import 'components/TodoTile.dart';
import 'components/buttons.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        appBarTheme: AppBarTheme(backgroundColor: Colors.yellow),
      ),

      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController newtaskcontroller = TextEditingController();
  List todolist = [];

Future<void> savetask()async{
  SharedPreferences  prefs = await SharedPreferences.getInstance();
  prefs.setString('todolist', jsonEncode(todolist));
  print(prefs.getString('todolist')) ;
}


  @override
  void initState() {
    super.initState();
    loadData();
  }

  // Load saved tasks
  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    String? data = prefs.getString("todolist");
    if (data != null) {
      setState(() {
        todolist = List<Map<String, dynamic>>.from(jsonDecode(data));
      });
    }
  }

  void myaleartdialoge(context , {index}) {
  if(index != null)
    newtaskcontroller.text = todolist[index]['text'].toString();


    showDialog(
      context: context,
      builder: (context) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AlertDialog(
              backgroundColor: Colors.yellow[200],
                content: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    TextFormField(
                      controller: newtaskcontroller,
                     decoration: InputDecoration(
                       labelText: index == null ? 'Enter Task' : 'Edit Task',
                       border: OutlineInputBorder()
                     ),
                    ),
                    MySizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        MyButtons(text: index == null ? 'Save' : 'Edit Save', ontap: () {
                          if(index != null) {
                            todolist[index]['text'] = newtaskcontroller.text
                                .toString();

                          }else{
                          todolist.add({"text": newtaskcontroller.text, "done": false});
                          }



                          newtaskcontroller.clear();
                          setState(() {
                          });
                          savetask();
                          Navigator.pop(context);
                        },

                        ),
                        MySizedBox(width: 8),
                        MyButtons(text: 'Cancel', ontap: () {
                          Navigator.pop(context);
                        },),
                      ],
                    )
                  ],
                ),
                ),

          ],
        );

      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.yellow,
        child: Icon(Icons.add),
        onPressed: () {
          newtaskcontroller.clear();
          myaleartdialoge(context , index: null);
        },
      ),

      backgroundColor: Colors.yellow[200],
      appBar: AppBar(title: Center(child: Text('To Do'))),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: todolist.length,
              itemBuilder: (context, index) {
                return TodoTile(
                  text: todolist[index]['text'],
                  ischecked: todolist[index]['done'],
                  onChanged: (value) {
                    setState(() {});
                    todolist[index]['done'] = value;
                    savetask();

                  }, onpressed1: (BuildContext p1) {
                    todolist.removeAt(index);
                    setState(() {

                    });
                    savetask();
                    }, onpressed2: (BuildContext p1) {
                  myaleartdialoge(context , index: index);
                },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
