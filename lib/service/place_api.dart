import 'dart:convert';
import 'package:http/http.dart' as http;
import '../domain/place/place.dart';
import '../domain/place/place_type.dart';

class PlaceApi {
  static const _baseUrl = 'http://109.73.206.134:8888/api/places';

  final http.Client client;

  PlaceApi({http.Client? client}) : client = client ?? http.Client();

  Future<List<Place>> getAllPlaces() async {
    try {
      final response = await client.get(Uri.parse(_baseUrl));
      if (response.statusCode != 200) {
        throw Exception('Ошибка сервера: ${response.statusCode}');
      }
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => _createPlaceFromJson(json)).toList();
    } catch (e) {
      throw Exception('Не удалось загрузить места: $e');
    }
  }

  Future<List<Place>> getPlacesByType(String type) async {
    try {
      final typeName = type.split('.').last.toLowerCase();
      final url = Uri.parse('$_baseUrl?type=$typeName');
      final response = await client.get(url);
      if (response.statusCode != 200) {
        throw Exception('Ошибка сервера: ${response.statusCode}');
      }
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => _createPlaceFromJson(json)).toList();
    } catch (e) {
      throw Exception('Не удалось загрузить места: $e');
    }
  }

  Future<List<Place>> searchPlaces(String query) async {
    try {
      final url = Uri.parse('$_baseUrl/search?q=$query&limit=10&offset=0');
      final response = await client.get(url);
      if (response.statusCode != 200) {
        throw Exception('Ошибка сервера: ${response.statusCode}');
      }
      final Map<String, dynamic> data = jsonDecode(response.body);
      final List<dynamic> results = data['results'];
      return results.map((result) => _createPlaceFromJson(result['place'])).toList();
    } catch (e) {
      throw Exception('Не удалось выполнить поиск: $e');
    }
  }

  Place _createPlaceFromJson(Map<String, dynamic> json) {
    return Place(
      id: json['id'].toString(),
      name: json['name'],
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      description: json['description'],
      type: PlaceType.values.firstWhere(
            (t) => t.name == json['type'],
        orElse: () => PlaceType.other,
      ),
      imageUrls: (json['urls'] as List?)?.cast<String>() ?? [],
      isFavorite: false,
    );
  }

  void close() {
    client.close();
  }
}