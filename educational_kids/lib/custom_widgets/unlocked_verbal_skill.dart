import 'package:educational_kids/screens/first_unit.dart';
import 'package:educational_kids/screens/profile.dart';
import 'package:flutter/material.dart';

class VerbalSkill extends StatelessWidget {
  final Image verbalSkillImage;
  const VerbalSkill({super.key, required this.verbalSkillImage});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onDoubleTap: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute<void>(builder: (context) => PofilePage()),
        );
      },
      child: Stack(
        clipBehavior: Clip.none,
        alignment: AlignmentDirectional.center,
        children: [
          Image.asset('assets/images/base_course_icon.png'),
          this.verbalSkillImage,
        ],
      ),
    );
  }
}
