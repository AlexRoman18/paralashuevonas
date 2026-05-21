import 'package:drawer/widgets/checkbox.dart';
import 'package:drawer/widgets/datepicker.dart';
import 'package:drawer/widgets/radiobutton.dart';
import 'package:drawer/widgets/slider.dart';
import 'package:drawer/widgets/switchclass.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _texto= "Pantalla de Principio";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ejercicio Drawer'),
      ),

      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: const Color.fromARGB(255, 250, 136, 240)),
              child: Text(
                "Menú",
                style: TextStyle(color: Colors.white, fontSize: 20),
              )
            ),
            ListTile(
              leading: Icon(Icons.linear_scale_rounded),
              title: Text('Slider'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SliderClass()),
              ),
            ),
            ListTile(
              leading: Icon(Icons.date_range_outlined),
              title: Text('DatePicker'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DatePickerPage()),
              ),
            ),
            ListTile(
              leading: Icon(Icons.switch_left_rounded),
              title: Text('Switch'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AimeScreen()),
              ),
            ),
            ListTile(
              leading: Icon(Icons.radio_button_checked),
              title: Text('radio button'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => PantallaRadio()),
              ),
            ),
            ListTile(
              leading: Icon(Icons.check_box),
              title: Text('checkbox'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CheckboxScreen()),
              ),
            ),
          ],
        ),
      ),

      body: Center(
        child: Text(_texto, style: TextStyle(fontSize: 24),),
      ),
    );
  }
}