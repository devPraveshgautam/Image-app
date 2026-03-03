import 'dart:io';

import 'package:get/get.dart';
import 'package:image_app/helper/db_helper.dart';
import 'package:image_app/model/image_model.dart';
import 'package:image_picker/image_picker.dart';

class ImageController extends GetxController {
  var dbHelper = DbHelper();
  final ImagePicker _picker = ImagePicker();
  var imageList = <ImageModel>[].obs;

  void getImages() async {
    var data = await dbHelper.getImages();
    imageList.value = data.map((e) => ImageModel.fromJson(e as Map<String, dynamic>)).toList();
   
  }

  void addImage() async {
    final XFile? picked = await _picker.pickImage(source: ImageSource.gallery);

    if (picked == null) return;

    final File imageFile = File(picked.path);
    final savedPath = await dbHelper.saveImagePermanently(imageFile);
    dbHelper.insertImage(savedPath);
    getImages();
  }
  void deleteImage(int id) async {
    await dbHelper.deleteImage(id);
    getImages();
  }

  @override
  void onInit() {
    getImages();
    // TODO: implement onInit
    super.onInit();
  }
}
