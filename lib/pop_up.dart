import 'dart:developer';
import 'package:flutter/material.dart';

import 'main_screen.dart';

class pop_up extends StatefulWidget {
  const pop_up({super.key});

  @override
  State<pop_up> createState() => _pop_upState();
}

class _pop_upState extends State<pop_up> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.green.shade900,
        title: Text("popup"),
      ),
      drawer: Drawer(
        
        child: 
        ListView(
          children: [
            UserAccountsDrawerHeader(
              accountName: Text("Rontu Mohonto"),
              accountEmail: Text("newscenery28@gmail.com"),
              currentAccountPicture: CircleAvatar(
                backgroundImage: NetworkImage("https://thumbs.dreamstime.com/b/colorful-customizable-cartoon-features-smiling-boy-dark-hair-red-shirt-profile-pic-illustration-335486580.jpg"),
              ),
              decoration: BoxDecoration(color: Colors.green.shade900),
            ),


            Column(
              children: [
                ListTile(
                  leading: Icon(Icons.home,color: Colors.green.shade900,),
                  title: Text("Home"),
                  onTap: (){},

                ),
                ListTile(
                  leading: Icon(Icons.person),
                  title: Text("Profile"),
                  onTap: (){},

                ),
                ListTile(
                  leading: Icon(Icons.settings),
                  title: Text("Settings"),
                  onTap: (){},

                ),
                ListTile(
                  leading: Icon(Icons.info),
                  title: Text("About"),
                  onTap: (){},

                ),
                ListTile(
                  leading: Icon(Icons.message),
                  title: Text("Message"),
                  onTap: (){},

                ),
                ListTile(
                  leading: Icon(Icons.notifications_none),
                  title: Text("Home"),
                  onTap: (){},

                ),
                ListTile(
                  leading: Icon(Icons.call),
                  title: Text("Call us"),
                  onTap: (){},

                ),
                ListTile(
                  leading: Icon(Icons.share),
                  title: Text("Share"),
                  onTap: (){},

                ),
                ListTile(
                  leading: Icon(Icons.folder_copy),
                  title: Text("Folders"),
                  onTap: (){},

                ),
                ListTile(
                  leading: Icon(Icons.history),
                  title: Text("History"),
                  onTap: (){},

                ),
                ListTile(
                  leading: Icon(Icons.feedback_outlined),
                  title: Text("Feedback"),
                  onTap: (){},

                ),
              ],


            ),

          ],



        ),
        
        
      ),

      body: SizedBox(
        height: 500,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                log("===========");

                showDialog(
                  barrierDismissible: true,
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      shape: OutlineInputBorder(
                        borderRadius: BorderRadius.zero,
                      ),

                      title: Text("title"),
                      content: Text("content"),

                      actions: [
                        InkWell(
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              child: Text("cancel"),
                            ),
                            color: Colors.green,
                          ),

                          onTap: () {
                            Navigator.pop(context);
                          },
                        ),

                        InkWell(
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              child: Text("Ok"),
                            ),
                            color: Colors.green,
                          ),

                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (ron) => main_screen(),
                              ),
                            );
                          },
                        ),
                      ],
                    );
                  },
                );
              },
              child: Text("Sign up"),
            ),
          ],
        ),
      ),
    );
  }
}
