import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:helia/controllers/gallery_photos_controller.dart';
import 'package:helia/ui_helper/custom_colors.dart';
import 'package:helia/ui_helper/custom_text.dart';

class GalleryPhotos extends StatefulWidget {
  const GalleryPhotos({super.key});

  @override
  State<GalleryPhotos> createState() => _GalleryPhotosState();
}

class _GalleryPhotosState extends State<GalleryPhotos> {

  final GalleryPhotosController galleryPhotosController  = Get.put(GalleryPhotosController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(height: 66,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      BackButton(),
                      SizedBox(width: 13,),
                      MyText(text: 'Gallery Hotel Photos', fontWeight: FontWeight.w700, fontSize: 20, color: MyColors.black),
                    ],
                  ),
                  SvgPicture.asset('assets/images/hotel_detail/Auto Layout Horizontal.svg',height: 24,width: 23,),
                ],
              ),
              SizedBox(height: 20,),
              SizedBox(
                height: 700,
                width: double.infinity,
                child: GridView.builder(
                  padding: EdgeInsets.zero,
                  primary: true,
                  itemCount: galleryPhotosController.image.length,
                  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 153,crossAxisSpacing: 13,mainAxisSpacing: 13,mainAxisExtent: 120), itemBuilder: (context, index) {
                  return  Image(image: AssetImage(galleryPhotosController.image[index]),height: 120,width: 153,);
                },),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
