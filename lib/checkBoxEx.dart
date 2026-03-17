import 'package:flutter/material.dart';

class CheckboxEx extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FAB',
      home: CheckboxHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CheckboxHomePage extends StatefulWidget {
  @override
  _CheckboxHomePage createState() => _CheckboxHomePage();
}
class _CheckboxHomePage extends State<CheckboxHomePage> {
  bool? value=false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(
            "Exapanded Container Example",
          ),
          backgroundColor: Colors.green.shade300,
          foregroundColor: Colors.black,
        ),
        body:Center(
          child: Row(
            children: [
              Checkbox(
                  value: value ,
                  onChanged: (bool ? newValue){
                    setState(() {
                      value=newValue ?? false;
                    });
                  }
              ),
              Text("Flutter completed")
            ],
          ),
        )

    );
  }
}