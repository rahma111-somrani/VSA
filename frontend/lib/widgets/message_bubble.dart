import 'package:flutter/material.dart';

class MessageBubble extends StatelessWidget{
 final String text;
 final bool isMe;

 // ignore: use_key_in_widget_constructors
 const MessageBubble({required this.text,required this.isMe});

 @override
 Widget build(BuildContext context){
  return Container(
   alignment:isMe?Alignment.centerRight:Alignment.centerLeft,
   padding:EdgeInsets.all(10),
   child:Container(
    padding:EdgeInsets.all(14),
    decoration:BoxDecoration(
     color:isMe?Colors.green[300]:Colors.grey[300],
     borderRadius:BorderRadius.circular(16),
    ),
    child:Text(text),
   ),
  );
 }
}