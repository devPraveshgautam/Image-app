import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_app/controller/image_controller.dart';

class ImageCard extends StatelessWidget {
  const ImageCard(this.imagePath,this.id,this.index,{super.key});
  final String imagePath;
  final int id;
  final int index;
  @override
  Widget build(BuildContext context) {
    var imageController = Get.find<ImageController>();
    return Dismissible(
      key: Key(id.toString()),
      background: Container(
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(8),
          
        
        ),
        child: Center(
          child: Text(
            'Delete',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      secondaryBackground: Container(
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(8),
          
        
        ),
        child: Center(
          child: Text(
            'Delete',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      onDismissed: (direction) {
        if(direction == DismissDirection.endToStart || direction == DismissDirection.startToEnd){
          imageController.deleteImage(id);
        } 
          

      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        height: 200,
        width: double.infinity,
        child: Card(
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.file(
                File(imagePath),
                fit: BoxFit.cover,
                          ),
              ),
              Positioned(child: 
              Text(
      
                index.toString(),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  backgroundColor: Colors.black54,
                ),
              )
              )
            ],
          ),
        ),
      ),
    );
  }
}