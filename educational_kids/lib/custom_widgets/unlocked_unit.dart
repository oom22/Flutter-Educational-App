import 'package:educational_kids/screens/first_unit.dart';
import 'package:flutter/material.dart';

class UnlockedUnit extends StatelessWidget {
  final String name;
  final Image indecator;
  const UnlockedUnit({super.key, required this.name, required this.indecator});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute<void>(builder: (context) => FirstUnit()),
        );
      },
      child: Container(
        height: 220,
        width: 170,
        decoration: BoxDecoration(
          color: Color.fromARGB(255, 233, 232, 231),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              this.name,
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 80),
            this.indecator,
          ],
        ),
      ),
    );
  }
}
