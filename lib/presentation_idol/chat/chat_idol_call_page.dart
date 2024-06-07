import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/helper.dart';

class ChatInIdolCallPage extends StatelessWidget {
  const ChatInIdolCallPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 400.0.toSizeWidth,
      height: MediaQuery.of(context).size.height - 72.0.toSizeHeight,
      color: Colors.red,
      child: ListView.builder(
        itemCount: 100,
        scrollDirection: Axis.vertical,
        itemBuilder: (context, index) => Text('data'),
      ),
    );
  }
}
