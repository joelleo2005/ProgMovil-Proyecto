import 'package:image_picker/image_picker.dart';
import 'package:lost_paws/utils/image_picker.dart';
import 'package:lost_paws/viewmodels/create_report_viewmodel.dart';

Future<void> imageAvatar(ImageSource source, void Function(String newAvatar) onAvatarPicked) async {
  String response = await pickImage(source) ?? "error";

  if(response != "error"){
    onAvatarPicked(response);
  }
}

Future<void> imageReport(ImageSource source, CreateReportViewModel viewModel) async{
  String response = await pickImage(source) ?? "error";

  if(response != "error"){
    viewModel.setCustomImageUrl(response);
  }
}