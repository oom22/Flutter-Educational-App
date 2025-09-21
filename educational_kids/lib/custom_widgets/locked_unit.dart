import 'package:flutter/material.dart';

class LockedUnit extends StatelessWidget {
  const LockedUnit({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      width: 170,
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 233, 232, 231),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(child: Image.asset("assets/images/lock.png")),
    );
  }
}
