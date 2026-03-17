import 'package:flutter/material.dart';

class Textfileex extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FAB',
      home: TextFleHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TextFleHomePage extends StatefulWidget {
  @override
  _TextFleHomePage createState() => _TextFleHomePage();
}
class _TextFleHomePage extends State<TextFleHomePage> {
  late String title;
  String text = "No Value Entered";

  void _setText() {
    setState(() {
      text = title;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "TextField Example",
        ),
        backgroundColor: Colors.green.shade300,
        foregroundColor: Colors.black,
      ),
      body: Column(
        children: [
          Padding(
              padding: EdgeInsetsGeometry.all(8),
            child: TextField(
              decoration: const InputDecoration(
                labelText:"Name",
              ),
              onChanged: (value)=>title=value,
            ),
          ),
          const SizedBox(height: 10,),
          ElevatedButton(
              onPressed: _setText,
              style: ButtonStyle(
                elevation: WidgetStatePropertyAll(10),
                backgroundColor: WidgetStatePropertyAll(Colors.blue),
                foregroundColor: WidgetStatePropertyAll(Colors.white)
              ),
              child:Text("Submit"),
          ),
          Text(text)
        ],
      )
    );
  }
}