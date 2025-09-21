import 'package:educational_kids/custom_widgets/locked_verbal_skill.dart';
import 'package:educational_kids/custom_widgets/unlocked_verbal_skill.dart';
import 'package:flutter/material.dart';

class FirstUnit extends StatelessWidget {
  const FirstUnit({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          children: [
            Container(
              color: Color.fromARGB(255, 233, 232, 231),
              height: 70,
              width: 900,
              child: Row(
                spacing: 20,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Verbal skills",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                  ),
                  Image.asset("assets/images/crown.png"),
                  Text(
                    "3",
                    style: TextStyle(
                      color: Color.fromARGB(255, 236, 192, 85),
                      fontSize: 25,
                    ),
                  ),
                  Image.asset("assets/images/diamond.png"),
                  Text(
                    "213",
                    style: TextStyle(color: Colors.blue, fontSize: 25),
                  ),
                ],
              ),
            ),
            SizedBox(height: 60),
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment(0, -5),

              children: [
                Container(
                  width: 210,
                  height: 125,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 233, 232, 232),
                    border: Border.all(
                      width: 3,
                      color: Color.fromARGB(255, 189, 189, 189),
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "Unit 1",
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 10,
                        children: [
                          Image.asset("assets/images/small_indicator.png"),
                          Text("3/40", style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                      SizedBox(height: 10),
                    ],
                  ),
                ),
                Image.asset("assets/images/hourse.png"),
              ],
            ),
            SizedBox(height: 30),

            VerbalSkill(
              verbalSkillImage: Image.asset('assets/images/pencil.png'),
            ),
            Row(
              children: [
                SizedBox(width: 180),
                Text("intro", style: TextStyle(fontSize: 25)),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                VerbalSkill(
                  verbalSkillImage: Image.asset('assets/images/book.png'),
                ),
                SizedBox(width: 15),
                VerbalSkill(
                  verbalSkillImage: Image.asset('assets/images/bike.png'),
                ),
              ],
            ),
            Row(
              children: [
                SizedBox(width: 80),
                Text("Phrases", style: TextStyle(fontSize: 25)),
                SizedBox(width: 75),
                Text("Travel", style: TextStyle(fontSize: 25)),
              ],
            ),
            LockedVerbalSkill(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                LockedVerbalSkill(),
                SizedBox(width: 15),
                LockedVerbalSkill(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
