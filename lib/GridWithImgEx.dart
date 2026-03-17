import 'package:flutter/material.dart';

class Gridwithimage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FAB',
      home: GridViewWithImage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class GridViewWithImage extends StatefulWidget {
  @override
  _GridViewWithImage createState() => _GridViewWithImage();
}
class _GridViewWithImage extends State<GridViewWithImage> {
  final images = [
    "assets/images/empgroup.jpg",
    "assets/images/professionalWomen.jpg",
    "assets/images/professional_women.jpg",
    "assets/images/emp_group.jpg"
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Grid View With Images",
        ),
        backgroundColor: Colors.green.shade300,
        foregroundColor: Colors.black,
      ),
      body: GridView.builder(
        itemCount:images.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 5,
            mainAxisSpacing: 5
        ), itemBuilder: (BuildContext context, int index) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            image: DecorationImage(
              image: AssetImage(images[index]),
              fit: BoxFit.cover,
            ),
          ),
        );
      },
      ),
    );
  }
}