import 'package:educational_kids/custom_widgets/locked_unit.dart';
import 'package:educational_kids/custom_widgets/unlocked_unit.dart';
import 'package:flutter/material.dart';

class Units extends StatelessWidget {
  const Units({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Center(
          child: ListView(
            children: [
              Container(
                color: Color.fromARGB(255, 233, 232, 231),
                height: 70,
                width: 900,
                child: Row(
                  spacing: 40,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset("assets/images/crown.png"),
                    Image.asset("assets/images/treasure.png"),
                    Image.asset("assets/images/heart.png"),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  SizedBox(width: 20),
                  Text(
                    "Logical Reasoning    ",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                  ),
                  Image.asset("assets/images/crown.png"),

                  Text(
                    "18/40",
                    style: TextStyle(color: Colors.grey, fontSize: 24),
                  ),
                ],
              ),
              Row(
                children: [
                  SizedBox(width: 25),
                  UnlockedUnit(
                    name: 'Unit 1',
                    indecator: Image.asset(
                      "assets/images/indicator_thirty.png",
                    ),
                  ),
                  SizedBox(width: 20),
                  LockedUnit(),
                ],
              ),
              Row(
                children: [
                  SizedBox(width: 20),
                  Text(
                    "Artistic thinking        ",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                  ),
                  Image.asset("assets/images/crown.png"),

                  Text(
                    "35/40",
                    style: TextStyle(color: Colors.grey, fontSize: 24),
                  ),
                ],
              ),
              Row(
                children: [
                  SizedBox(width: 25),
                  UnlockedUnit(
                    name: 'Unit 1',
                    indecator: Image.asset(
                      "assets/images/indicator_seventy_five.png",
                    ),
                  ),
                  SizedBox(width: 20),
                  LockedUnit(),
                ],
              ),
              Row(
                children: [
                  SizedBox(width: 20),
                  Text(
                    "Verbal skills                ",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                  ),
                  Image.asset("assets/images/crown.png"),

                  Text(
                    "3/40",
                    style: TextStyle(color: Colors.grey, fontSize: 24),
                  ),
                ],
              ),
              Row(
                children: [
                  SizedBox(width: 25),
                  UnlockedUnit(
                    name: 'Unit 1',
                    indecator: Image.asset("assets/images/indicator_ten.png"),
                  ),
                  SizedBox(width: 20),
                  LockedUnit(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
