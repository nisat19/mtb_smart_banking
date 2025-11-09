import 'package:flutter/material.dart';

class PhoneNumberList extends StatelessWidget {
  final List<String> secondList = [
    "Item A",
    "Item B",
    "Item C",
    "Item D",
    "Item E"
  ];

  PhoneNumberList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Second Screen'),
      ),
      body: ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: secondList.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(secondList[index]),
          );
        },
      ),
    );
  }
}
