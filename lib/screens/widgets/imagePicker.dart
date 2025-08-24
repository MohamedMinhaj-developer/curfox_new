import 'dart:io';
import 'package:curfox/infrastructure/models/app/callbacks.dart';
import 'package:flutter/material.dart';
import 'package:curfox/helpers/colors.dart';
import 'package:curfox/infrastructure/models/app/menuItem.dart';
import 'package:image_picker/image_picker.dart';
import 'modalBottomSheet.dart';

showImagePickerOptions(BuildContext context, FileCallback setImage) {
  final picker = ImagePicker();
  showModalSheet(
    context,
    [
      MenuItem(
        icon: Icons.camera_alt,
        iconSize: 25,
        itemName: "Camera",
        color: AppColors.gray['darker'],
        onTap: () async {
          Navigator.of(context).pop();
          final pickedFile = await picker.getImage(source: ImageSource.camera);
          if (pickedFile != null) {
            setImage(File(pickedFile.path));
          }
        },
      ),
      MenuItem(
        icon: Icons.storage,
        iconSize: 25,
        itemName: "Gallery",
        color: AppColors.gray['darker'],
        onTap: () async {
          Navigator.of(context).pop();
          final pickedFile = await picker.getImage(source: ImageSource.gallery);
          if (pickedFile != null) {
            setImage(File(pickedFile.path));
          }
        },
      ),
    ],
    200,
  );
}
