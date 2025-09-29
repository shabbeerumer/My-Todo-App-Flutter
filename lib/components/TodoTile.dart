import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class TodoTile extends StatefulWidget {
  final String text;
  final bool ischecked;
  final Function(bool?)? onChanged;
  final Function(BuildContext)? onpressed1;
  final Function(BuildContext)? onpressed2;
  TodoTile({super.key , required this.text , required this.ischecked , required this.onChanged, required this.onpressed1 , required this.onpressed2 ,});

  @override
  State<TodoTile> createState() => _TodoTileState();
}

class _TodoTileState extends State<TodoTile> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.all(20.0),
      child: Slidable(
        endActionPane: ActionPane(
          // A motion is a widget used to control how the pane animates.
          motion: const ScrollMotion(),

          // A pane can dismiss the Slidable.

          children:  [
            // A SlidableAction can have an icon and/or a label.
            SlidableAction(
              onPressed: widget.onpressed1,
              backgroundColor: Color(0xFFFE4A49),
              foregroundColor: Colors.white,
              icon: Icons.delete,

            ),

            SlidableAction(
              onPressed: widget.onpressed2,
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
              icon: Icons.edit,

            ),
          ],

      ), child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.yellow
        ),
        child: Row(
          children: [
            Checkbox(
              value: widget.ischecked,
              onChanged: widget.onChanged,
              activeColor: Colors.black,

            ),
            Text(widget.text ,
                style: widget.ischecked   ?
                TextStyle(decoration: TextDecoration.lineThrough , fontSize: 15 , fontWeight: FontWeight.bold)
                    : TextStyle(fontSize: 15 , fontWeight: FontWeight.bold)

            ),


          ],
        ),
      ),
      ));
  }
}
