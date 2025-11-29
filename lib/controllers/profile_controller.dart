
import 'dart:io';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ProfileController extends GetxController{
  RxList data = [
    ['assets/images/profile_and_settings/Profile.svg','Edit Profile'],
    ['assets/images/profile_and_settings/Wallet.svg','Payment'],
    ['assets/images/profile_and_settings/Notification.svg','Notifications'],
    ['assets/images/profile_and_settings/Shield Done.svg','Security'],
    ['assets/images/profile_and_settings/Info Square.svg','Help'],
  ].obs;

  RxBool theme = false.obs;

  Rx<File?> image = Rx<File?>(null);

  Future getImage()async{
    ImagePicker picker = ImagePicker();
    XFile? picked = await picker.pickImage(source: ImageSource.gallery);
    if(picked != null){
      image.value = File(picked.path);
    }
  }

}