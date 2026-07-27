part of 'pages.dart';

class ImagePage extends StatelessWidget {
  ImagePage({super.key});

  TFLiteModel model = TFLiteModel();

  @override
  Widget build(BuildContext context) {
    model.loadModel();

    File img = Provider.of<ImageData>(context, listen: false).img!;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Tampilkan Gambar",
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
      body: Container(
        padding: const EdgeInsets.all(20),
        width: width(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            Image.file(img),
            
            const SizedBox(
              height: 20,
            ),
                
            CustomButton(
              onPressed: () async {               
                List<String> output = await model.classifyImage(img);
                Provider.of<ImageData>(context, listen: false).startPredicted(output);
                
                if ( Provider.of<ImageData>(context, listen: false).checkLabel()) {
                  Navigator.popAndPushNamed(context, "/result-page");
                }
                
              },
              icon: Icons.wifi_protected_setup_sharp,
              text: "Mulai",
            ),
                
            const SizedBox(
              height: 10,
            ),
                
            CustomButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icons.cancel,
              text: "Pilih Ulang",
            ),
          ],
        ),
      ),
    );
  }
}
