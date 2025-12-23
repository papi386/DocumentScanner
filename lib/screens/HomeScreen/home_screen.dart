import 'dart:io';
import 'dart:typed_data';
import 'package:document_scanner/screens/RecognizerScreen/recognizer_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late ImagePicker imagePicker;

  @override
  void initState() {
    super.initState();
    imagePicker = ImagePicker();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.only(top: 50, bottom: 15, left: 5, right: 5),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Card(
            child: Container(
              height: 70,
              color: Colors.teal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InkWell(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.scanner,
                          size: 30,
                          color: Colors.white,
                        ),
                        Text("scan", style: TextStyle(color: Colors.white)),
                      ],
                    ),
                    onTap: () {},
                  ),
                  InkWell(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.document_scanner,
                          size: 30,
                          color: Colors.white,
                        ),
                        Text(
                          "document scanner",
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                    onTap: () {},
                  ),
                  InkWell(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.assignment_sharp,
                          size: 30,
                          color: Colors.white,
                        ),
                        Text("Enhance", style: TextStyle(color: Colors.white)),
                      ],
                    ),
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ),
          Card(
            color: Colors.black,
            child: Container(
              height: MediaQuery.of(context).size.height - 300,
            ), //size of the screen ,
          ),
          Card(
            child: Container(
              height: 100,
              color: Colors.teal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InkWell(
                    child: const Icon(
                      Icons.rotate_left,
                      size: 30,
                      color: Colors.white,
                    ),
                    onTap: () {},
                  ),
                  InkWell(
                    child: const Icon(
                      Icons.camera,
                      size: 50,
                      color: Colors.white,
                    ),
                    onTap: () {},
                  ),
                  InkWell(
                    child: const Icon(
                      Icons.image_outlined,
                      size: 30,
                      color: Colors.white,
                    ),
                    onTap: () async {
                      XFile? xfile = await imagePicker.pickImage(
                        source: ImageSource.gallery,
                      );

                      if (xfile != null) {
                        if (kIsWeb) {
                          // On Web, read bytes
                          Uint8List bytes = await xfile.readAsBytes();
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (ctx) => RecognizerScreen(bytes: bytes),
                            ),
                          );
                        } else {
                          // On Mobile/Desktop, use File
                          File image = File(xfile.path);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (ctx) => RecognizerScreen(file: image),
                            ),
                          );
                        }
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
