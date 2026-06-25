import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MyApp());
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bus Details', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _imageSection(),
            _headerSection(),
            _iconsButtons(),
            _text1(),
            _text2(),
            _text3(),
            _text4(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        label: Text('ON BUS'),
        icon: Icon(Icons.add),
      ),
    );
  }

  Padding _text4() {
    return Padding(
            padding: EdgeInsets.all(5),
            child: Row(
              children: [
                SizedBox(width: 15),
                Icon(Icons.circle, size: 5),
                Text(
                  ' Bus has arrived at Attingal',
                  style: TextStyle(fontSize: 20),
                ),
              ],
            ),
          );
  }

  Padding _text3() {
    return Padding(
            padding: EdgeInsets.all(5),
            child: Row(
              children: [
                SizedBox(width: 15),
                Icon(Icons.circle, size: 5),
                Text(
                  ' Bus has departed from Attingal',
                  style: TextStyle(fontSize: 20),
                ),
              ],
            ),
          );
  }

  Padding _text2() {
    return Padding(
            padding: EdgeInsets.all(5),
            child: Row(
              children: [
                SizedBox(width: 15),
                Icon(Icons.circle, size: 5),
                Text(
                  ' Bus has arrived at Varkala',
                  style: TextStyle(fontSize: 20),
                ),
              ],
            ),
          );
  }

  Padding _text1() {
    return Padding(
            padding: EdgeInsets.all(5),
            child: Row(
              children: [
                SizedBox(width: 15),
                Icon(Icons.circle, size: 5),
                Text(
                  ' Bus has departed from Varkala',
                  style: TextStyle(fontSize: 20),
                ),
              ],
            ),
          );
  }

  Padding _iconsButtons() {
    return Padding(
            padding: EdgeInsets.only(top: 20, bottom: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [Icon(Icons.call), Text('Call')],
                ),

                Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [Icon(Icons.message), Text('Message')],
                ),

                Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [Icon(Icons.share), Text('Share')],
                ),
              ],
            ),
          );
  }

  Padding _headerSection() {
    return Padding(
            padding: EdgeInsets.all(15),
            child: Row(
              children: [
                Column(
                  children: [
                    Text('Bus Number: 123', style: TextStyle(fontSize: 19)),
                    SizedBox(height: 1),
                    Text(
                      'Driver Name: Abu',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                Spacer(),
                Icon(Icons.circle, color: Colors.green, size: 18),
                SizedBox(width: 5),
                Text('On Time'),
              ],
            ),
          );
  }

  Image _imageSection() {
    return Image.network(
            'https://thumbs.dreamstime.com/b/white-tour-bus-10177874.jpg',
          );
  }
}
