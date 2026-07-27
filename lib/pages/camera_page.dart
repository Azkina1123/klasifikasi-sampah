part of 'pages.dart';

class CameraPage extends StatefulWidget {
  CameraDescription camera;
  CameraPage({super.key, required this.camera});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  late CameraController _controller;
  late Future<void> _initializeControllerFuture;

  @override
  void initState() {
    super.initState();
    // To display the current output from the Camera,
    // create a CameraController.
    _controller = CameraController(
      // Get a specific camera from the list of available cameras.
      widget.camera,
      // Define the resolution to use.
      ResolutionPreset.medium,
    );

    // Next, initialize the controller. This returns a Future.
    _initializeControllerFuture = _controller.initialize();
  }

  
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Ambil Gambar",
          textAlign: TextAlign.center,
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
          color: Colors.white,
        ),
        backgroundColor: Colors.blueAccent,
      ),

      body: Stack(
        children: [
          Container(
            height: height(context),
          ),
      
          Container(
            height: height(context)
            ,
            // width: width(context),
            child: FutureBuilder<void>(
            future: _initializeControllerFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done) {
                return CameraPreview(_controller);
              } else {
                return const Center(child: CircularProgressIndicator());
              }
            },
                    ),
          ),
      
          Positioned(
            bottom:0,
            child: Container(
              height: 125,
              color: Color.fromARGB(150, 0, 0, 0),
              child: Container(
                width: width(context),
                padding: EdgeInsets.only(top: 20,),
                alignment: Alignment.topCenter,
                child: ElevatedButton(
                  onPressed: _takePicture,
                  style: ElevatedButton.styleFrom(
                    shape: const CircleBorder(),
                    minimumSize: const Size(65, 65),
                    backgroundColor: Colors.amber
                  ),
                  child: const Icon(Icons.camera_alt, size: 30, color: Colors.black,),
                )
              ),
            ),
          )
      
        ]
      ),

    );
  }

  
  void _takePicture() async {
    try {
      await _initializeControllerFuture;
      final image = await _controller.takePicture();

      if (!context.mounted) return;

      // crop gambar
      Provider.of<ImageData>(context, listen: false)
          .inputImage(File((await _cropImage(image)).path));
      Navigator.popAndPushNamed(context, "/image-page");

    } catch (e) {
      print(e);
    }
  }
  Future<XFile> _cropImage(XFile imageFile) async {
    final croppedImage = await ImageCropper().cropImage(
        sourcePath: imageFile.path,
        aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1));
    return XFile(croppedImage!.path);
  }


}
