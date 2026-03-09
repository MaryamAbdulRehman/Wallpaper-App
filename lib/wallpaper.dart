import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_wallpaper_manager/flutter_wallpaper_manager.dart';

class WallpaperScreen extends StatefulWidget {
  final dynamic GetLink;
  const WallpaperScreen({super.key, required this.GetLink});

  @override
  State<WallpaperScreen> createState() => _WallpaperScreenState();
}

class _WallpaperScreenState extends State<WallpaperScreen> {

  setWallpaper() async{
    int location=WallpaperManager.HOME_SCREEN;
    var file= await DefaultCacheManager().getSingleFile(widget.GetLink);
    var result= (await WallpaperManager
        .setWallpaperFromFile(
        file.path,
        location));
  }
  setLockWallpaper() async{
    int location=WallpaperManager.LOCK_SCREEN;
    var file= await DefaultCacheManager().getSingleFile(widget.GetLink);
    var result= (await WallpaperManager
        .setWallpaperFromFile(
        file.path,
        location));
  }
  setBothWallpaper() async{
    int location=WallpaperManager.BOTH_SCREEN;
    var file= await DefaultCacheManager().getSingleFile(widget.GetLink);
    var result= (await WallpaperManager
        .setWallpaperFromFile(
        file.path,
        location));
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Column(
          children: [
            Expanded(
              child: InteractiveViewer(
                child: Image(
                  fit: BoxFit.cover,
                  image: NetworkImage(widget.GetLink),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                setState(() {
                  setWallpaper();
                });
              },
              child: Container(
                color: Colors.green,
                height: 40,
                width: double.infinity,
                child: Text(
                  'Home Screen',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 25,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                setState(() {
                  setLockWallpaper();
                });
              },
              child: Container(
                color: Colors.blueGrey,
                height: 40,
                width: double.infinity,
                child: Text(
                  'Lock Screen',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 25,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                setState(() {
                  setBothWallpaper();
                });
              },
              child: Container(
                color: Colors.orange,
                height: 40,
                width: double.infinity,
                child: Text(
                  'Home and Lock Screens',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 25,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
