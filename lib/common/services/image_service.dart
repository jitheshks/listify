import 'dart:io';

import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:listify/common/services/permission_service.dart';

class ImageService {
  final ImagePicker _picker = ImagePicker();
  final PermissionService _permissionService =
      PermissionService();

Future<File?> pickFromCamera() async {
  final hasPermission =
      await _permissionService.requestCameraPermission();

  if (!hasPermission) {
    return null;
  }

  final XFile? image = await _picker.pickImage(
    source: ImageSource.camera,
    imageQuality: 90,
  );

  if (image == null) return null;

  return _cropImage(image.path);
}

Future<File?> pickFromGallery() async {
  final hasPermission =
      await _permissionService.requestGalleryPermission();

  if (!hasPermission) {
    return null;
  }

  final XFile? image = await _picker.pickImage(
    source: ImageSource.gallery,
    imageQuality: 90,
  );

  if (image == null) return null;

  return _cropImage(image.path);
}

 Future<File?> _cropImage(String path) async {
  final CroppedFile? croppedImage =
      await ImageCropper().cropImage(
    sourcePath: path,
    compressQuality: 90,
    uiSettings: [
      AndroidUiSettings(
        toolbarTitle: 'Crop Image',
        lockAspectRatio: true,

        aspectRatioPresets: [
          CropAspectRatioPreset.square,
        ],
      ),

      IOSUiSettings(
        title: 'Crop Image',

        aspectRatioPresets: [
          CropAspectRatioPreset.square,
        ],
      ),
    ],
  );

  if (croppedImage == null) {
    return null;
  }

  return File(croppedImage.path);
}
}