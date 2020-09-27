import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import './signup.dart';
import './home.dart';
import 'package:shared_preferences/shared_preferences.dart';

// to check If any user is logged in OR not
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences prefs = await SharedPreferences.getInstance();
  var email = prefs.getString('email');
  print(email);
  runApp(MaterialApp(
      debugShowCheckedModeBanner: false,
      home: email == null
          ? MyApp()
          : Home(
              email: email,
            )));
}

// void main() => runApp(MaterialApp(
//       home: MyApp(),
//       theme: ThemeData(primarySwatch: Colors.purple),
//     ));

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: Scaffold(
            appBar: AppBar(
              title: Text('User Login'),
              backgroundColor: Colors.purple[900],
            ),
            body: Center(child: LoginUser())));
  }
}

class LoginUser extends StatefulWidget {
  LoginUserState createState() => LoginUserState();
}

class LoginUserState extends State {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

// Function to Login
  Future login() async {
    String email = emailController.text;
    String password = passwordController.text;

    // var url = 'http://192.168.42.250/flutter/login.php';

     var url = 'https://ametabolous-makeup.000webhostapp.com/Flutter/login.php';
    var data = {'email': email, 'password': password};
    var response = await http.post(url, body: json.encode(data));
    var message = jsonDecode(response.body);

    if (message == 'Success') {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setString('email', emailController.text);
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => Home(email: emailController.text)));
    } else {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: new Text(message),
            actions: <Widget>[
              FlatButton(
                child: new Text("OK"),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SingleChildScrollView(
            child: Center(
      child: Column(
        children: <Widget>[
          SizedBox(
            height: 100,
          ),
          Container(
              width: 280,
              padding: EdgeInsets.all(10.0),
              child: TextField(
                controller: emailController,
                autocorrect: true,
                decoration: InputDecoration(
                  hintText: 'Email Address',
                  border: OutlineInputBorder(),
                  labelText: 'Email',
                ),
              )),
          Container(
              width: 280,
              padding: EdgeInsets.all(10.0),
              child: TextField(
                controller: passwordController,
                autocorrect: true,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: 'Password',
                  border: OutlineInputBorder(),
                  labelText: 'Password',
                ),
              )),
          RaisedButton(
            onPressed: login,
            color: Colors.green,
            textColor: Colors.white,
            padding: EdgeInsets.all(10),
            child: Text('Login'),
          ),
          Text("OR"),
          RaisedButton(
            color: Colors.blue,
            textColor: Colors.white,
            padding: EdgeInsets.all(10),
            child: Text('Signup'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Signup()),
              );
            },
          ),
        ],
      ),
    )));
  }
}
