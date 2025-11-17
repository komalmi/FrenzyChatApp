import 'package:chat_app/chat_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _textEditingController = TextEditingController();
  final List<ChatMessage> _chatMessage = <ChatMessage> [];

  void _handleMessage(String text){
    ChatMessage message =  ChatMessage(text : text);
    setState(() {
      _chatMessage.insert(0, message);
    });
    _textEditingController.clear();
  }

  Widget _textComposer(){
    return  Container(
      margin: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Row(
        children: [
          Flexible(child: TextField(
            decoration: InputDecoration.collapsed(hintText: "Send a Message"),
            controller: _textEditingController,
            onSubmitted: _handleMessage,
          ),),
          IconButton(

              onPressed: (()=>_handleMessage(_textEditingController.text)),
              icon: Icon(Icons.send)),
        ],
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Flexible(
          child: ListView.builder(
            padding: const EdgeInsets.all(8.0),
            reverse: true,
            itemBuilder: (int , index) => _chatMessage[index],
            itemCount: _chatMessage.length,

          ),

        ),
        const Divider(height: 4.0,),
        Container(
          decoration: BoxDecoration(
              color: Theme.of(context).cardColor
          ),
          child: _textComposer(),
        )
      ],
    );
  }
}
