import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:get/get_utils/src/extensions/export.dart';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:school/theme/app_theme.dart';

class DetailesStuImagePicker extends StatefulWidget {
  final String title;
  final String? tooltip;
  final String? image;
  final Function(String)? onImagePicked;
  final double maxWidthContainer;
  final double maxHeightContainer;

  const DetailesStuImagePicker({
    super.key,
    required this.title,
    this.tooltip,
    this.image,
    this.onImagePicked,
    required this.maxWidthContainer,
    required this.maxHeightContainer,
  });

  @override
  State<DetailesStuImagePicker> createState() => _DetailesStuImagePickerState();
}

class _DetailesStuImagePickerState extends State<DetailesStuImagePicker> {
  bool isclicked = false;
  bool isloading = false;
  String? currentImage;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (isloading) {
      return Center(child: CircularProgressIndicator());
    } else {
      return SizedBox(
        width: widget.maxWidthContainer,
        height: widget.maxHeightContainer,
        child: Container(
          decoration: AppTheme.getPremiumPrimaryDecoration(context),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: _pickImage,
              borderRadius: BorderRadius.circular(12),
              splashColor: Colors.blue.withValues(alpha: 0.2),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: buildImageContent(),
              ),
            ),
          ),
        ),
      );
    }
  }

  Future<void> _pickImage() async {
    if (isclicked) return;
    isclicked = true;
    setState(() {
      isloading = true;
    });
    try {
      final result = await FilePicker.platform.pickFiles(type: FileType.image);
      isclicked = false;
      if (result != null && result.files.single.path != null) {
        final originalFile = File(result.files.single.path!);

        final compressedBytes = await compressAndSaveImage(originalFile.path);
        if (compressedBytes == null) {
          return;
        }
        setState(() {
          widget.onImagePicked!(compressedBytes);
          currentImage = compressedBytes;
        });
      }
    } catch (_) {
    } finally {
      setState(() {
        isclicked = false;
        isloading = false;
      });
    }
  }

  FutureBuilder<String> buildImageContent() {
    return FutureBuilder(
      future: getFullPath(currentImage),
      builder: (context, snapshot) {
        final path = snapshot.data;
        if (path != "" && path != null && path.isNotEmpty) {
          final File file = File(path);
          if (file.existsSync()) {
            return Image.file(
              file,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            );
          }
        }
        return Center(
          child: Text(
            '${'select_image'.tr}(${widget.title})',
            style: const TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
      },
    );
  }

  Future<String> getFullPath(String? image) async {
    Directory document = await getApplicationDocumentsDirectory();
    String documentPath = document.path;
    if (image != null && image.isNotEmpty && image != "null" && image != "") {
      return p.join(documentPath, image);
    } else {
      return p.join(documentPath, widget.image);
    }
  }

  Future<String?> compressAndSaveImage(String originalFilePath) async {
    try {
      File originalFile = File(originalFilePath);
      if (!await originalFile.exists()) {
        return null;
      }
      Directory document = await getApplicationDocumentsDirectory();
      String documentPath = document.path;

      final String folderPath = p.join(documentPath, '.imagesDatabase');
      final Directory dbFolder = Directory(folderPath);

      if (!await dbFolder.exists()) {
        await dbFolder.create(recursive: true);
        if (Platform.isWindows) {
          await Process.run('attrib', ['+h', folderPath]);
        }
      }

      Uint8List bytes = await originalFile.readAsBytes();
      if (bytes.isEmpty) {
        return null;
      }
      img.Image? decodedImage = img.decodeImage(bytes);
      if (decodedImage == null) {
        return null;
      }
      isclicked = false;
      img.Image resizedImage = img.copyResize(decodedImage, width: 1024);
      List<int> compressedBytes = img.encodeJpg(resizedImage, quality: 70);
      String fileName = "${DateTime.now().millisecondsSinceEpoch}.jpg";
      String fullPath = p.join(folderPath, fileName);
      File(fullPath).writeAsBytesSync(compressedBytes);
      if (widget.image != null && widget.image!.isNotEmpty) {
        final file = File(p.join(documentPath, widget.image));
        if (await file.exists()) {
          await file.delete();
        }
      }
      return p.join('.imagesDatabase', fileName);
    } catch (e) {
      return null;
    }
  }
}
