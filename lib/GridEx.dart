import 'package:flutter/material.dart';

class RiyaEmp extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FAB',
      home: RiyaHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class RiyaHomePage extends StatefulWidget {
  @override
  _RiyaHomePage createState() => _RiyaHomePage();
}
class _RiyaHomePage extends State<RiyaHomePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(
            "Riya App Bar",
          ),
          backgroundColor: Colors.green.shade300,
          foregroundColor: Colors.black,
        ),
        body: GridView(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              crossAxisSpacing: 5,
              mainAxisSpacing: 5
            ),
          children: List.generate(10,(index){
           return Padding(
               padding: EdgeInsetsGeometry.all(8),
                   child: Container(
                     color: Colors.green.shade50,
                child: Center(
                  child: Image(
                    image: AssetImage("professionalWomen.jpg"),
                    
                  ),
                ),
           ),
           ) ;
          }
          ),
        ),
    );
  }
}