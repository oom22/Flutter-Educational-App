import 'package:flutter/material.dart';

class LockedVerbalSkill extends StatelessWidget {
  const LockedVerbalSkill({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Stack(
        alignment: AlignmentDirectional.center,
        children: [
          Image.asset('assets/images/base_course_icon.png'),
          Image.asset('assets/images/skill_lock.png'),
        ],
      ),
    );
  }
}
