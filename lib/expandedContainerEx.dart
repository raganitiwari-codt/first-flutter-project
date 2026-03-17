import 'package:flutter/material.dart';

class ExpandedContainerEx extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FAB',
      home: ExpandedHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ExpandedHomePage extends StatefulWidget {
  @override
  _ExpandedHomePage createState() => _ExpandedHomePage();
}
class _ExpandedHomePage extends State<ExpandedHomePage> {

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
          child: Column(
            children: [
              Expanded(
                  child: Container(
                    margin: EdgeInsetsGeometry.all(10),
                    color: Colors.amberAccent,
                    padding: EdgeInsetsGeometry.all(5),
                    child: Image.asset("assets/images/empgroup.jpg"),
                  )
              ),
              const SizedBox(width: 10,),
              Row(
                children: [
                  Expanded(
                      child: Container(
                        margin: EdgeInsetsGeometry.all(10),
                          color: Colors.amberAccent,
                          padding: EdgeInsetsGeometry.all(5),
                          child: Image.asset("assets/images/professionalWomen.jpg"),
                      )
                  ),
                  const SizedBox(width: 10,),
                  Expanded(
                      child: Container(
                        margin: EdgeInsetsGeometry.all(10),
                        color: Colors.amberAccent,
                        padding: EdgeInsetsGeometry.all(5),
                        child: Image.asset("assets/images/professional_women.jpg"),
                      )
                  ),
                ],
              ),
              Expanded(
            child: Container(
              margin: EdgeInsetsGeometry.all(10),
              color: Colors.amberAccent,
              padding: EdgeInsetsGeometry.all(5),
              child: Image.asset("assets/images/emp_group.jpg"),
            )
              )

            ],
          ),
        )

    );
  }
}