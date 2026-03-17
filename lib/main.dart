import 'package:first_flutter_project/CarouselEx.dart';
import 'package:first_flutter_project/GridEx.dart';
import 'package:first_flutter_project/GridWithImgEx.dart';
import 'package:first_flutter_project/checkBoxEx.dart';
import 'package:first_flutter_project/expandedContainerEx.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage()
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0;
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(100, 210, 110, 100),
      appBar: AppBar(
        backgroundColor: Colors.lightBlue,
        title: Center(
          widthFactor: 250,
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Text('This is my app bar',style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold,color: Colors.black)),
            )),
      ),
        body: ListView(

          children: <Widget>[

            ListTile(
              leading: const Icon(Icons.person,color: Colors.blue),
              title: const Text("Ragani Tiwari"),
              subtitle: const Text("Junior Software Engineer"),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Icon(Icons.woman),
                  Icon(Icons.work),
                  Icon(Icons.arrow_forward_ios, color: Colors.green,)
                ],
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const RaganiEmp()),
                );
              },
            ),
            const Divider(thickness: 1,color: Colors.green,),
            ListTile(
              leading: const Icon(Icons.person,color: Colors.blue),
              title: const Text("Aman Tiwari"),
              subtitle: const Text("Software Engineer"),
              trailing: const Icon(Icons.arrow_forward_ios,color: Colors.green),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => GridViewWithImage()),
                );
              },

            ),
            const Divider(thickness: 1,color: Colors.green),
            ListTile(
              leading: const Icon(Icons.person,color: Colors.blue),
              title: const Text("Vinay Kumar Verma"),
              subtitle: const Text("Software Engineer"),
              trailing: const Icon(Icons.arrow_forward_ios, color: Colors.green,),
              onTap: (){
                Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context)=>ExpandedContainerEx()),
                );
              },
            ),
            const Divider(thickness: 1,color: Colors.green),
            ListTile(
              leading: const Icon(Icons.person,color: Colors.blue),
              title: const Text("Riys Singh"),
              subtitle: const Text("Quality Assurance"),
              trailing: const Icon(Icons.arrow_forward_ios,color: Colors.green),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => RiyaEmp()),
                );
              },
            ),
            const Divider(thickness: 1,color: Colors.green),
            ListTile(
              leading: const Icon(Icons.person,color: Colors.blue),
              title: const Text("Akash Tanwar"),
              subtitle: const Text("Frontend Developer"),
              trailing: const Icon(Icons.arrow_forward_ios,color: Colors.green),
              onTap: (){
                Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context)=>CheckboxEx())
                );
              },
            ),
            const Divider(thickness: 1,color: Colors.green),
            const ListTile(
              leading: Icon(Icons.person,color: Colors.blue),
              title: Text("Lalit Prajapat"),
              subtitle: Text("Junior Software Engineer"),
              trailing: Icon(Icons.arrow_forward_ios,color: Colors.green),
            ),
            const Divider(thickness: 1,color: Colors.green),
            const ListTile(
              leading: Icon(Icons.person,color: Colors.blue),
              title: Text("Hariom Kesharwani"),
              subtitle: Text("Founder"),
              trailing: Icon(Icons.arrow_forward_ios,color: Colors.green),
            ),
            const Divider(thickness: 1,color: Colors.green),
            const ListTile(
              leading: Icon(Icons.person,color: Colors.blue),
              title: Text("Ishita Singh"),
              subtitle: Text("Designer"),
              trailing: Icon(Icons.arrow_forward_ios,color: Colors.green),
            ),
            const Divider(thickness: 1,color: Colors.green),
            const ListTile(
              leading: Icon(Icons.person,color: Colors.blue),
              title: Text("Malhan"),
              subtitle: Text("Software Engineer"),
              trailing: Icon(Icons.arrow_forward_ios,color: Colors.green),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
            onPressed:() {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Floating Action Button Pressed')),
              );
            },
            child: Icon(Icons.add, color: Colors.green,),
          backgroundColor: Colors.white,
        ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
             //  here i want to add icons and name and email
                decoration:BoxDecoration(
                  color: Colors.lightBlueAccent
                ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person),
                  ),
                  Text("CODT TECH INFO",style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400, color: Colors.black),),
                  Text("admin@codttech.info",style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: Colors.black),),
                ],
              ),

            ),
            ListTile(
              title: Text("ListTile 1"),
              onTap: (){
                Navigator.pop(context);
              },
              trailing: Icon(Icons.person, color: Colors.green,),
            ),
            Divider(thickness: 1, color: Colors.blue,),
            ListTile(
              title: Text("ListTile 2 "),
              onTap: (){
                Navigator.pop(context);
              },
              trailing: Icon(Icons.home, color: Colors.green,),
            ),
            Divider(thickness: 1, color: Colors.blue,),
            ListTile(
              title: Text("ListTile 3 "),
              onTap: (){
                Navigator.pop(context);
              },
              trailing: Icon(Icons.settings, color: Colors.green,),
            ),
            Divider(thickness: 1, color: Colors.blue,),
          ],

        ),

      ),
      endDrawer:Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.white70
              ),
                child: Text("This is a end Drawer",style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400, color: Colors.orange))
            ),
            ListTile(
              title: Text("listTile first"),
              onTap: (){
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text("listTile second"),
              onTap: (){
                Navigator.pop(context);
              },
            )
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.grey,
          items: const<BottomNavigationBarItem>[
            BottomNavigationBarItem(
                icon: Icon(Icons.home,color: Colors.blue,),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings,color: Colors.blue,),
              label: "Settings",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person,color: Colors.blue,),
              label: "Profile",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search,color: Colors.blue,),
              label: "Search",
            )
          ],
          currentIndex: _selectedIndex,
        selectedItemColor: Colors.green,
        onTap: _onItemTapped,
      ),
      persistentFooterButtons: [
        TextButton(
            onPressed: (){},
            child: Text("This is Footer 1")
        ),
        TextButton(onPressed: (){},
            child: Text("This is Footer 2"))
      ],
      resizeToAvoidBottomInset: false,
      drawerScrimColor: Colors.black.withOpacity(0.5),

    );
  }
}
