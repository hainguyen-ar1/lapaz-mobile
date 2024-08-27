import 'package:flutter/material.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
// import 'dart:html' as html;

class FakeOrderPage extends StatelessWidget {
  const FakeOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
          onTap: () {
            // html.window.open('http://localhost:8000/homePageKitchen', '_self');
          },
          child: Text(
            'Go to HomepageKitchen',
            style: MyTextStyle.body1,
          )),
    );
  }
}
