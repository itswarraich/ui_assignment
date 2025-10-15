import 'dart:convert';
import 'package:assignment/model/post_model.dart';
import 'package:http/http.dart' as http;

class PostApi {
  final String baseUrl = "https://jsonplaceholder.typicode.com/posts";

  Future<List<PostModel>> fetchPosts() async {
    try {
      final response = await http
          .get(
            Uri.parse(baseUrl),
            headers: {
              "Accept": "application/json",
              "User-Agent": "FlutterApp/1.0", 
            },
          )
          .timeout(const Duration(seconds: 8));

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = jsonDecode(response.body);
        return jsonData.map((json) => PostModel.fromJson(json)).toList();
      } else {
        throw Exception("Server returned ${response.statusCode}");
      }
    } on http.ClientException catch (e) {
      throw Exception("Network error: ${e.message}");
    } on FormatException {
      throw Exception("Invalid JSON response");
    } on Exception catch (e) {
      throw Exception("Failed to load posts: ${e.toString()}");
    }
  }
}
