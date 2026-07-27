part of 'pages.dart';

class HomePage extends StatelessWidget {
  CameraDescription camera;
  HomePage({super.key, required this.camera});

  // String? imgPath;
  @override
  Widget build(BuildContext context) {
    if (Provider.of<ImageData>(context, listen: false).checkImage()) {
      Provider.of<ImageData>(context, listen: false).resetImage();
    }

    if (!Provider.of<ImageData>(context, listen: false).checkCamera()) {
      Provider.of<ImageData>(context, listen: false).inputCamera(camera);
    }

    return Scaffold(
      // app bar =====================================
      appBar: AppBar(
        title: const Center(
          child: Text(
            "Klasifikasi Sampah",
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
        backgroundColor: Colors.blueAccent,
        leading: null,
        automaticallyImplyLeading: false,
      ),

      body: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(vertical: 100),
        width: MediaQuery.of(context).size.width,
        height: height(context),
        // color: Colors.amber,

        child: Column(
          // mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            const Text(
              "Harap pilih gambar terlebih dahulu! \n",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),

            // tombol pilih gambar ------------------------------
            CustomButton(
              onPressed: () {
                Navigator.pushNamed(context, "/camera-page");
              },
              icon: Icons.camera_alt,
              text: "Buka Kamera",
            ),

            SizedBox(height: 10,),

            const Text(
              "atau",
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10,),

            CustomButton(
              onPressed: () {
                _getFromGallery(context);
              },
              icon: Icons.image,
              text: "Buka Galeri",
            ),
          ],
        ),
      ),
    );
  }

  void _getFromGallery(context) async {
    XFile? pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 60,
    );

    if (pickedFile != null) {
      Provider.of<ImageData>(context, listen: false)
          .inputImage(File((await _cropImage(pickedFile)).path));
      Navigator.pushNamed(context, "/image-page");
    }
  }

  Future<XFile> _cropImage(XFile imageFile) async {
    final croppedImage = await ImageCropper().cropImage(
        sourcePath: imageFile.path,
        aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1));
    return XFile(croppedImage!.path);

    // if (croppedImage != null) {
    //   setState(() {
    //     _selectedImage = XFile(croppedImage.path);
    //   });
    // }
  }
}
