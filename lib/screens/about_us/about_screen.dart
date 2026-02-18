import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../widgets/Strings.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(CupertinoIcons.back, size: 24),
        ),
        title: const Text('About Us'),
      ),
      body: const Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Welcome to ${Strings.appName}!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text(
              'We are a team of passionate individuals who are dedicated to providing a seamless car washing experience for our users.',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 20),
            Text(
              'Our mission is to make car washing easy, convenient, and affordable for everyone.',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 20),
            Text(
              'We believe in using technology to simplify the car washing process, and to provide a better experience for our users.',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 40),
            Row(
              children: <Widget>[
                Icon(Icons.location_on, size: 24),
                SizedBox(width: 10),
                Text(
                  'Headquarters: [Address]',
                  style: TextStyle(fontSize: 18),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: <Widget>[
                Icon(Icons.phone, size: 24),
                SizedBox(width: 10),
                Text(
                  'Phone: [Phone Number]',
                  style: TextStyle(fontSize: 18),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: <Widget>[
                Icon(Icons.email, size: 24),
                SizedBox(width: 10),
                Text(
                  'Email: [Email Address]',
                  style: TextStyle(fontSize: 18),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
