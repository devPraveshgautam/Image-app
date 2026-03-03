import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:get/get.dart';
class DbHelper {
  Future<Database> database() async{
    var databasesPath = await getDatabasesPath();
    String path = join(databasesPath, 'my_database.db');
    var database = await openDatabase(path, version: 1, onCreate: (db, version) {
      db.execute('CREATE TABLE images(id INTEGER PRIMARY KEY AUTOINCREMENT, url TEXT)');
    });
    return database;

  }

  Future<void> insertImage(String url) async {
    final db = await database();
    var check = await db.rawInsert('INSERT INTO images(url) VALUES(?)', [url]);
    if(check > 0){
      Get.snackbar('Success', 'Image inserted successfully');
    } else {
      Get.snackbar('Error', 'Failed to insert image');
    }
  }
  Future<List<Map>> getImages() async {
    final db = await database();
    var images = await db.rawQuery('SELECT * FROM images');
    return images;
  }
  Future<void> deleteImage(int id) async {
    final db = await database();
    await db.rawDelete('DELETE FROM images WHERE id = ?', [id]);
    
  }
  // save image permanently
  Future<String> saveImagePermanently(File image) async {
  final dir = await getApplicationDocumentsDirectory();
  final newImage =
      await image.copy('${dir.path}/${DateTime.now().millisecondsSinceEpoch}.png');
  return newImage.path;
}


}