import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SearchTextFieldExample extends StatefulWidget {
  const SearchTextFieldExample({super.key});

  @override
  State<SearchTextFieldExample> createState() => _SearchTextFieldExampleState();
}

class _SearchTextFieldExampleState extends State<SearchTextFieldExample> {
  late TextEditingController textController;

  @override
  void initState() {
    super.initState();
    textController = TextEditingController(text: 'initial text');
  }

  @override
  void dispose() {
    textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: Colors.black,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: CupertinoSearchTextField(
            style: const TextStyle(color: Colors.white),
            backgroundColor: const Color(0xFF795C34).withOpacity(0.2),
            controller: textController,
            placeholder: 'Search',
            placeholderStyle: const TextStyle(color: Colors.white24),
          ),
        ),
      ),
    );
  }
}
