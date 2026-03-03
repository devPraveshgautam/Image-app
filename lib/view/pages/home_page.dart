import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_app/controller/image_controller.dart';
import 'package:image_app/view/widget/image_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ImageController());
    final imageController = Get.find<ImageController>();
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          imageController.addImage();
        },
        child: const Icon(Icons.add),
      ),
      appBar: AppBar(
        title: const Text('Home Page'),
      ),
      body:  Center(
        child: 
          Obx( () =>
            ListView.builder(
              itemCount: imageController.imageList.length,
              itemBuilder: (context, index) {
                return  Padding(
                  padding: EdgeInsets.all(8.0),
                  child: ImageCard(
                    imageController.imageList[index].url.toString(),
                    imageController.imageList[index].id!,
                    index+1,
                  ),
                );
              },
            ),
          ),
      ),
    );
  }
}