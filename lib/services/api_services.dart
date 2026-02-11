import 'dart:convert';

import 'package:http/http.dart' as http;
 
class ApiServices {

  static const String _apiKey = '6b940ae1';

  static const String _baseUrl = 'https://www.omdbapi.com/';
 
  // 🔍 ดึงซีรีส์ 20 เรื่อง (2 หน้า)

  static Future<List<dynamic>> searchBLSeries(String keyword) async {

    List<dynamic> allResults = [];
 
    for (int page = 1; page <= 2; page++) {

      final url =

          '$_baseUrl?apikey=$_apiKey&s=$keyword&type=series&page=$page';
 
      final response = await http.get(Uri.parse(url));

      final data = json.decode(response.body);
 
      if (response.statusCode == 200 && data['Response'] == 'True') {

        allResults.addAll(data['Search']);

      }

    }
 
    return allResults;

  }
 
  // 📺 ดึงรายละเอียดซีรีส์

  static Future<Map<String, dynamic>> getSeriesDetail(String imdbID) async {

    final url =

        '$_baseUrl?apikey=$_apiKey&i=$imdbID&plot=full';
 
    final response = await http.get(Uri.parse(url));

    final data = json.decode(response.body);
 
    if (response.statusCode == 200 && data['Response'] == 'True') {

      return data;

    } else {

      throw Exception('Failed to load series detail');

    }

  }

}

 