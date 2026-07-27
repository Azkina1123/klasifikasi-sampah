import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'pages/pages.dart';
import "providers/providers.dart";
import "package:camera/camera.dart";

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final cameras = await availableCameras();
  final firstCamera = cameras.first;

  runApp(MyApp(camera: firstCamera,));
}

class MyApp extends StatelessWidget {
  CameraDescription camera;
  MyApp({super.key, required this.camera});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => ImageData(),
      child: MaterialApp(
        title: 'Klasifikasi Sampah',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        // home: const HomePage(),
        routes: {
          "/": (ctx) => HomePage(camera: camera,),
          "/image-page": (ctx) => ImagePage(),
          "/result-page": (ctx) => const ResultPage(),
          "/camera-page":(ctx) => CameraPage(camera: camera,)
        },
        initialRoute: "/",
      ),
    );
  }
}
