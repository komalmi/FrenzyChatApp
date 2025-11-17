import 'package:flutter/material.dart';

class ChatMessage extends StatelessWidget {
  String name = "Komal";
  final String text;
   ChatMessage({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(right: 8.0),
            child: CircleAvatar(
              child: Text(name[0]),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name,style: Theme.of(context).textTheme.titleMedium,),
              Container(
                margin: const EdgeInsets.only(top: 8.0),
                child: Text(text),
              )
            ],
          )
        ],
      ),
    );
  }
}

