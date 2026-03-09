import 'dart:async';

import 'package:flutter/material.dart';
import 'home.dart';
import 'main.dart';

// class MySplash extends StatefulWidget {
//   const MySplash({super.key});
//
//   @override
//   State<MySplash> createState() => _MySplashState();
// }
//
// class _MySplashState extends State<MySplash> {
//   @override
//   void initState() {
//     super.initState();
//     Timer(
//       Duration(seconds: 10),
//       () => Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (BuildContext context) => Home()),
//       ),
//     );
//   }
//
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         drawer: Drawer(),
//         backgroundColor: Colors.orange[400],
//         body: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 'A simple and elegant wallpaper app to browse, download, and set HD wallpapers for your mobile device.',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
//               ),
//               SizedBox(height: 20),
//
//               Container(
//                 // color: Colors.yellow,
//                 height: 350,
//                 width: 300,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.only(
//                     topLeft: Radius.circular(30),
//                     bottomRight: Radius.circular(30),
//                   ),
//                 ),
//                 child: Column(
//                   children: [
//                     Center(
//                       child: Padding(
//                         padding: EdgeInsets.all(10),
//                         child: CircleAvatar(
//                           radius: 120,
//                           backgroundImage: AssetImage('images/wallaper app.jpeg'),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: 5),
//                     Text('22-arid-5146', style: TextStyle(fontSize: 20)),
//                   ],
//                 ),
//               ),
//               SizedBox(height: 50),
//               CircularProgressIndicator(color: Colors.white70, strokeWidth: 10),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'dart:async';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // Fade animation
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);
    _controller.forward();

    // Navigate to next screen after 3 seconds
    Future.delayed(Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Home()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1A2980), Color(0xFF26D0CE)], // blue to aqua gradient
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: FadeTransition(
            opacity: _animation,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // App logo
               CircleAvatar(
                 radius: 100,
                 backgroundImage: AssetImage('images/wallaperSplash.jpg'),
               ),
                 SizedBox(height: 20),
                // App name
                 Text(
                  'WallPix',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
