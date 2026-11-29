import 'dart:convert';
import 'package:image_picker/image_picker.dart';

Future<String?> pickImage(ImageSource source) async {
  final picker = ImagePicker();
  try {
    final picked = await picker.pickImage(
      source: source,
      maxWidth: 600,
      maxHeight: 600,
      imageQuality: 75,
    );
    if (picked != null) {
      final bytes = await picked.readAsBytes();
      final base64String = 'data:image/jpeg;base64,${base64Encode(bytes)}';

      return base64String;
    }
  } catch (e) {
    throw Exception(e);
  }
  return null;
}