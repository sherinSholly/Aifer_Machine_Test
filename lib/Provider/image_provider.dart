import 'package:aifer_machine_test/Models/image_model.dart';
import 'package:aifer_machine_test/Services/api_services.dart';
import 'package:flutter/material.dart';

class ImageProviderClass extends ChangeNotifier {
  final ApiServices apiServices = ApiServices();

  List<ImageModel> imageList = [];

  bool isLoading = false;

  Future<void> fetchImages() async {
    try {
      isLoading = true;
      notifyListeners();

      final response = await apiServices.getImages();

      imageList = response;
    } catch (e) {
      debugPrint("Error fetching images: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
