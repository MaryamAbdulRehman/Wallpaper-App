import 'package:flutter/material.dart';
import 'package:wallpaperapp/splash.dart';
import 'home.dart';
import 'wallpaper.dart';


// void main(){
//   Map<String,int> result={
//     'a':200,
//     'b':500,
//     'z':700
//   };
//   print(result.length);
//   print(result.keys);
//   print(result.values);
//   print(result['b']);
// }

void main() {
  runApp(Route());
}

class Route extends StatelessWidget {
  const Route({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SplashScreen());
  }
}
