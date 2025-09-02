

///Drawer, Tabbar, TabbarView
import 'package:flutter/material.dart';
import 'package:flutter_practiceall/Module_8/class-1.dart';
import 'package:flutter_practiceall/Module_8/class-2.dart';
class Module9Class2 extends StatelessWidget {
  const Module9Class2({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text("Drawer and Tabbar"),
      
          ///Tabbar
      
          bottom: TabBar(tabs: [
            Tab(
              icon: Icon(Icons.home),
              text: "Home",
            ),
            Tab(
              icon: Icon(Icons.star),
              text: "Fav",
            ),
            Tab(
              icon: Icon(Icons.settings),
              text: "Settings",
            ),
            Tab(
              icon: Icon(Icons.search),
              text: "Search",
            ),
          ]
          ),
        ),
        drawer: Drawer(
          child: ListView(
            children: [
              DrawerHeader(child: Column(
                children: [
                  CircleAvatar(
                    radius: 42,
                    backgroundImage: NetworkImage("https://thumbs.dreamstime.com/b/falling-drop-rain-blue-earth-image-water-splash-crown-shape-water-splash-crown-shape-falling-drop-earth-140453719.jpg"),
                  ),  ///only for profice pic
                  SizedBox(height: 10),
                  Text("Nusrat Jahan",style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.bold),),
                  //SizedBox(height: 5),
                  Text("nusrat23@gmail.com",style: TextStyle(fontWeight: FontWeight.w300,fontSize: 10),),
                ],
              )),
      
              ListTile(
                leading: Icon(Icons.person_outlined),
                title: Text("My Profile"),
                onTap: (){},
              ),
              Divider(),
              ListTile(
                leading: Icon(Icons.group_outlined),
                title: Text("New group"),
                onTap: (){},
              ),
              ListTile(
                leading: Icon(Icons.person),
                title: Text("Contacts"),
                onTap: (){},
              ),
              ListTile(
                leading: Icon(Icons.call),
                title: Text("Calls"),
                onTap: (){},
              ),
              ListTile(
                leading: Icon(Icons.bookmark),
                title: Text("Saved Massages"),
                onTap: (){},
              ),
              ListTile(
                leading: Icon(Icons.settings),
                title: Text("Settings"),
                onTap: (){},
              ),
              Divider(),
              ListTile(
                leading: Icon(Icons.person_add),
                title: Text("Invite Friends "),
                onTap: (){},
              ),
              ListTile(
                leading: Icon(Icons.help_outline),
                title: Text("Telegram Features"),
                onTap: (){},
              )
            ],
          ),
        ),

        body: TabBarView(
          children: [
            Container(
              height: 200,
              color: Colors.red,
              child: Text("This is Home",style: TextStyle(fontSize: 20),),
            ),
            Container(
              height: 200,
              color: Colors.blue,
              child: Text("Favorite",style: TextStyle(fontSize: 20),),
            ),
            Module8Class1(),
            Module8Class2()
          ],
        ),
      
      ),
    );
  }
}
