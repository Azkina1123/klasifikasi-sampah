part of 'widgets.dart';

class TFLiteModel {
  Interpreter? _interpreter;
  List<String> classes = ["Kaca", "Kardus", "Kertas", "Metal", "Plastik"];

  Future<void> loadModel() async {
    try {
      // Muat model dari assets
      _interpreter = await Interpreter.fromAsset('assets/models/model.tflite');
    } catch (e) {
      print(e);
    }
  }

  Future<List<List<List<double>>>> preprocessImage(File imageFile) async {
    // load gambar sebagai bytes
    final imageBytes = await imageFile.readAsBytes();
    img.Image? image = img.decodeImage(imageBytes);

    // resize gambar
    img.Image resizedImage = img.copyResize(
      image!,
      width: 224, height: 224,
    );

    // convert gambar menjadi float
    List<List<List<double>>> input = List.generate(
      224, // Sesuaikan dengan ukuran input model
      (y) => List.generate(
        224,
        (x) => [
          resizedImage.getPixel(x, y).r.toDouble(),
          resizedImage.getPixel(x, y).g.toDouble(),
          resizedImage.getPixel(x, y).b.toDouble()
        ],
      ),
    );

    return input;
  }

  Future<List<dynamic>> runInference(File imageFile) async {
    // preprocess image
    var input = await preprocessImage(imageFile);

    // siapkan input tensor
    var inputTensor = List.generate(
      1, 
      (_) => input
    );

    // siapkan output tensor
    var output = List.filled(5, 0)
        .reshape([1, 5]); // jumlah kelasnya ada 5

    _interpreter!.run(inputTensor, output);

    return output[0]; // Output prediksi
  }

  List<String> processOutput(List<dynamic> output) {
    // temukan index yg memuat nilai paling tinggi
    List<double> newOutput = output.cast<double>();
    double maxValue =
        newOutput.reduce((curr, next) => curr > next ? curr : next);
    int maxIndex = newOutput.indexOf(maxValue);

    List<String> result = [classes[maxIndex].toString(), "${(maxValue * 100).toInt()}%"];

    return result;
  }

  Future<List<String>> classifyImage(File imageFile) async {
    await loadModel();
    var output = await runInference(imageFile);
    return processOutput(output);
  }
}
