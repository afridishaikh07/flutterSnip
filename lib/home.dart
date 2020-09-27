import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import './main.dart';

class Home extends StatelessWidget {
  final String email;

  Home({Key key, @required this.email}) : super(key: key);

  // logout(BuildContext context) {
  //   Navigator.pop(context);
  // }

  Future<void> logout(context) async {
    WidgetsFlutterBinding.ensureInitialized();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('email', null);

    //to go back in MyApp
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (BuildContext context) => MyApp()));
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: Scaffold(
            appBar:
                AppBar(title: Text('Home'), automaticallyImplyLeading: false),
            body: Center(
                child: Column(
              children: <Widget>[
                Container(
                    width: 280,
                    padding: EdgeInsets.all(10.0),
                    child: Text('Hello, ' + email,
                        style: TextStyle(fontSize: 20))),
                RaisedButton(
                  onPressed: () {
                    logout(context);
                  },
                  color: Colors.red,
                  textColor: Colors.white,
                  child: Text('Logout'),
                ),
              ],
            ))));
  }
}
