import 'dart:convert';

import 'package:flutter/material.dart';
import 'main.dart';
import 'package:http/http.dart' as http;
import 'wallpaper.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List Images_list = [];
  int Page = 1;
  connectionAPI() async {
    await http
        .get(
          Uri.parse('https://api.pexels.com/v1/curated/?per_page=80'),
          headers: {
            'Authorization':
                'LAWDRpEOOGDNqWXJrn9UJjxJ0P0YFqYom4SopirFsblpwog6VvoFZig2',
          },
        )
        .then((value) {
          // print(value.body);
          Map result = jsonDecode(value.body);
          // print(result['photos']);
          setState(() {
            Images_list.addAll(result['photos']);
            // print(Images_list.length);
            print(Images_list[0]['src']['large2x']);
          });
        });
  }

  @override
  void initState() {
    // TODO: implement initState
    connectionAPI();
    super.initState();
  }

  LoadingNextPageAPI() async {
    Page++;
    await http
        .get(
          Uri.parse('https://api.pexels.com/v1/curated?page=$Page&per_page=80'),
          headers: {
            'Authorization':
                'LAWDRpEOOGDNqWXJrn9UJjxJ0P0YFqYom4SopirFsblpwog6VvoFZig2',
          },
        )
        .then((value) {
          // print(value.body);
          Map result = jsonDecode(value.body);
          // print(result['photos']);
          setState(() {
            Images_list.addAll(result['photos']);
            // print(Images_list.length);
            // print(Images_list[0]['src']['tiny']);
          });
          print(Images_list.length);
        });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Center(
        child: Text(' $Page',
        textAlign: TextAlign.center,),
    ),
        backgroundColor: Colors.white,),
        drawer: Drawer(),
        body: Column(
          children: [
            Expanded(
              child: GridView.builder(
                itemCount: Images_list.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 5,
                  mainAxisSpacing: 5,
                ),
                itemBuilder: (context, index) {
                  return Container(
                    color: Colors.black,

                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => WallpaperScreen(
                                  GetLink: Images_list[index]['src']['large2x'],
                                ),
                          ),
                        );
                      },
                      child: Column(
                        children: [
                          Expanded(

                            child: Image(
                              loadingBuilder: (context, child, loadingProgress) {
                                if (loadingProgress == null) {
                                  return child;
                                } else {
                                  return CircularProgressIndicator(
                                    color: Colors.white,
                                  );
                                }
                              },
                              fit: BoxFit.cover,
                              image: NetworkImage(
                                Images_list[index]['src']['large2x'],
                              ),
                            ),
                          ),
                          Text( 'ID: ${Images_list[index]['id']}',style: TextStyle(color: Colors.white),)
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            GestureDetector(
              onTap: () {
                LoadingNextPageAPI();
              },
              child: Container(
                color: Colors.black,
                height: 40,
                width: double.infinity,
                child: Text(
                  'Loading More',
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
