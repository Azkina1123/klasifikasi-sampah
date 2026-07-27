part of 'pages.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    String label = Provider.of<ImageData>(context, listen: false).label!;
    List<String> contents =
        Provider.of<ImageData>(context, listen: false).contents!;

    File img = Provider.of<ImageData>(context, listen: false).img!;
    String persentase =
        Provider.of<ImageData>(context, listen: false).persentase!;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Hasil Klasifikasi",
          textAlign: TextAlign.center,
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context, "/");
          },
          icon: const Icon(Icons.arrow_back),
          color: Colors.white,
        ),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        child: Container(
          width: width(context),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.file(img),
              const SizedBox(
                height: 20,
              ),
              Text(
                "$label ($persentase)",
                style: const TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              SizedBox(
                width: width(context),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Penjelasan penanganan sampah:",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    for (int i = 0; i < contents.length; i++)
                      ListTile(
                        leading: const Text("-"),
                        title: Text(
                          contents[i],
                          style: const TextStyle(fontSize: 16),
                        ),
                            ),
                    // Text(
                    //   content,
                    //   style: TextStyle(fontSize: 16),
                    // ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
