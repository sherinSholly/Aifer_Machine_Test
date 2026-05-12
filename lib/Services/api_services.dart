import 'dart:convert';
import 'package:aifer_machine_test/Models/image_model.dart';
import 'package:http/http.dart' as http;

class ApiServices {
  Future<List<ImageModel>> getImages() async {
    final response = await http.get(Uri.parse("https://picsum.photos/v2/list"));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      return data.map((e) => ImageModel.fromJson(e)).toList();
    } 
    else {
      throw Exception("Failed to load images");
    }
  }
}
