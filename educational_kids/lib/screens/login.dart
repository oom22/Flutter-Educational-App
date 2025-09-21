import 'package:educational_kids/features/login_info/login_info.dart';
import 'package:educational_kids/screens/units.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<StatefulWidget> createState() => _stateee();
}

@override
// ignore: camel_case_types
class _stateee extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 251, 245, 242),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 110),
            Image.asset("assets/images/logo.png"),
            Form(
              key: _formKey,
              child: Container(
                padding: const EdgeInsets.all(30.0),
                child: Column(
                  children: [
                    TextFormField(
                      controller: _usernameController,
                      decoration: const InputDecoration(
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                        ),
                        border: OutlineInputBorder(),
                        labelText: 'Username',
                      ),
                      validator: (value) {
                        if ((value == null || value.isEmpty)) {
                          return "please enter a valid username";
                        }

                        return null;
                      },
                    ),
                    SizedBox(height: 30),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: const InputDecoration(
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                        ),
                        border: OutlineInputBorder(),
                        labelText: 'Password',
                      ),
                      validator: (value) {
                        if ((value == null || value.isEmpty)) {
                          return "please enter a valid password";
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                SizedBox(width: 230),
                Text(
                  "Forgot Password?",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19),
                ),
              ],
            ),
            SizedBox(height: 20),
            InkWell(
              child: Image.asset("assets/images/go_button.png"),
              onTap: () {
                if (_formKey.currentState!.validate()) {
                  LoginInfo.setName(_usernameController.text);
                  LoginInfo.setPassword(_passwordController.text);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute<void>(builder: (_) => Units()),
                  );
                }
              },
            ),
            SizedBox(height: 30),
            RichText(
              text: TextSpan(
                text: "Don't have account yet? ",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.black,
                ),
                children: const <TextSpan>[
                  TextSpan(
                    text: "Sign Up",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color.fromRGBO(119, 178, 159, 1),
                    ),
                  ),
                ],
              ),
            ),
            // SizedBox(height: 119),
            Image.asset('assets/images/login_page_picture.png'),
          ],
        ),
      ),
    );
  }
}
