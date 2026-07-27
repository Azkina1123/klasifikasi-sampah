part of 'providers.dart';

class ImageData extends ChangeNotifier {
  File? img;
  String? label;
  String? persentase;
  List<String>? contents;

  CameraDescription? camera;

  void inputImage(File file) {
    img = file;
    notifyListeners();
  }

  void resetImage() {
    img = null;
    label = null;
    persentase = null;
    // notifyListeners();
  }

  bool checkImage() {
    return img != null;
  }

  void startPredicted(List<String> predicted) {
    label = predicted[0];
    persentase = predicted[1];

    switch (label) {
      case "Kaca":
        contents = [
          "Sampah berbentuk wadah dapat digunakan kembali sebagai tempat penyimpanan.",
          "Apabila berupa pecahan kaca, maka kumpulkan tiap pecahan dan bungkus dengan kardus atau kain agar tidak berbahaya.",
          "Jangan menangani pecahan kaca menggunakan tangan secara langsung."
        ];
      case "Kardus":
        contents = [
          "Kardus dapat dipakai kembali sebagai tempat menyimpan barang jika masih dalam keadaan bagus.",
          "Jika ingin dibuang, lipat sampah-sampah kardus dan kumpulkan menjadi satu.",
          "Pisahkan kardus yang bersih dengan yang kotor.",
        ];
      case "Kertas":
        contents = [
          "Kertas yang masih bersih dan tidak sobek dapat digunakan kembali untuk mencatat.",
          "Jika ingin dibuang, maka pisahkan dengan sampah basah agar kertas tetap kering.",
          "Kumpulkan sampah-sampah kertas menjadi satu dan ikat agar tidak tercecer."
        ];

      case "Metal":
        contents = [
          "Sampah berupa kaleng dapat ditekan atau dilipat agar tidak memakan tempat.",
          "Sampah metal yang tajam dibungkus dengan kardus atau kain agar tidak berbahaya."
        ];

      case "Plastik":
        contents = [
          "Bersihkan sampah plastik agar tidak berbau.", 
          "Jangan campur sampah plastik dengan bahan organik.", 
          "Jika masih dalam kondisi yang bagus, sebaiknya digunakan kembali."
        ];
    }
    notifyListeners();
  }

  bool checkLabel() {
    return label != null;
  }

  void inputCamera(CameraDescription cam) {
    camera = cam;
    notifyListeners();
  }

  bool checkCamera() {
    return camera != null;
  }
}
