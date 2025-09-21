import 'dart:io';

import 'package:educational_kids/features/login_info/login_info.dart';
import 'package:educational_kids/screens/challenges.dart';
import 'package:flutter/material.dart';

class PofilePage extends StatefulWidget {
  const PofilePage({super.key});

  @override
  State<StatefulWidget> createState() => _statee();
}

class _statee extends State<PofilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Center(
          child: ListView(
            // padding: EdgeInsets.only(left: 5, right: 5),
            children: [
              Container(
                color: Color.fromARGB(255, 233, 232, 231),
                height: 70,
                width: 900,
                child: Row(
                  spacing: 40,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Profile",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 30,
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  SizedBox(width: 20),
                  (Text(
                    LoginInfo.userName,
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.w400),
                  )),
                  SizedBox(width: 72),
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 70,
                    child: Image.asset('assets/images/Ellipse_1.png'),
                  ),
                ],
              ),
              Row(
                children: [
                  SizedBox(width: 20),
                  Text(
                    "Rager22",
                    style: TextStyle(fontSize: 20, color: Colors.grey),
                  ),
                ],
              ),
              Row(
                children: [
                  SizedBox(width: 20),
                  Image.asset('assets/images/clock.png'),
                  Text("  Joined March 2022", style: TextStyle(fontSize: 20)),
                ],
              ),
              Divider(color: Colors.black),
              Image.asset('assets/images/friends_update.png'),
              SizedBox(height: 15),
              Text('Statistics', style: TextStyle(fontSize: 32)),
              Wrap(
                spacing: 10,

                children: [
                  Container(
                    width: 200,
                    height: 60,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: ListTile(
                      isThreeLine: true,

                      leading: CircleAvatar(
                        child: ClipOval(
                          child: Image.asset('assets/images/fire.png'),
                        ),
                      ),

                      title: Text('3'),
                      subtitle: Text("Day Streak"),
                    ),
                  ),
                  Container(
                    width: 200,
                    height: 60,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: ListTile(
                      isThreeLine: true,

                      leading: CircleAvatar(
                        child: ClipOval(
                          child: Image.asset('assets/images/lightning.png'),
                        ),
                      ),

                      title: Text('1432'),
                      subtitle: Text("Total XP"),
                    ),
                  ),

                  Container(
                    width: 200,
                    height: 60,

                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: ListTile(
                      isThreeLine: true,

                      leading: CircleAvatar(
                        child: ClipOval(
                          child: Image.asset('assets/images/bronze_medal.png'),
                        ),
                      ),

                      title: Text('Bronze'),
                      subtitle: Text("Current League"),
                    ),
                  ),
                  Container(
                    width: 200,
                    height: 60,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: ListTile(
                      isThreeLine: true,

                      leading: CircleAvatar(
                        child: ClipOval(
                          child: Image.asset('assets/images/medal.png'),
                        ),
                      ),

                      title: Text('0'),
                      subtitle: Text("Top 3 Finishes"),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              Row(
                spacing: 160,
                children: [
                  Text("Friends", style: TextStyle(fontSize: 30)),

                  Text(
                    "Add Friends",
                    style: TextStyle(
                      color: Color.fromARGB(255, 2, 161, 251),
                      fontSize: 25,
                    ),
                  ),
                ],
              ),
              Card(
                elevation: 0,
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: Colors.blue),
                ),
                child: DefaultTabController(
                  length: 2,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TabBar(
                        tabs: const [
                          Tab(text: 'FOLLOWING'),
                          Tab(text: 'FOLLOWERS'),
                        ],

                        indicator: UnderlineTabIndicator(
                          borderSide: BorderSide(width: 3, color: Colors.blue),
                          insets: const EdgeInsets.symmetric(horizontal: 16),
                        ),
                      ),
                      ListTile(
                        title: Text('Hardi'),
                        subtitle: Text('4367 XP'),
                        trailing: Icon(Icons.arrow_forward_ios_rounded),
                      ),
                      ListTile(
                        title: Text('Krishna'),
                        subtitle: Text('2334 XP'),
                        trailing: Icon(Icons.arrow_forward_ios_rounded),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 50),
              Container(
                height: 220,

                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey,
                      spreadRadius: 4,
                      blurRadius: 7,
                      offset: Offset(0, 3), // changes position of shadow
                    ),
                  ],
                  border: Border.all(),
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Image.asset('assets/images/black_cat.png'),
                        RichText(
                          text: TextSpan(
                            text: 'Invite your friends\n',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                            children: const <TextSpan>[
                              TextSpan(
                                text:
                                    "Tell your friends it's\nfree and fun to learn\non Mental up!",
                                style: TextStyle(fontWeight: FontWeight.w400),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 25),

                    InkWell(
                      onDoubleTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute<void>(
                            builder: (context) => Challenges(),
                          ),
                        );
                      },
                      child: Container(
                        height: 44,
                        width: 320,
                        child: Center(
                          child: Text(
                            'INVITE FRIENDS',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                        ),
                        decoration: BoxDecoration(
                          color: Color.fromARGB(255, 2, 161, 251),
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Color.fromARGB(255, 2, 161, 251),
                              blurRadius: 8,
                              offset: Offset(0, 3),
                              spreadRadius: 0.0,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
