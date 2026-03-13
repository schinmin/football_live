import 'dart:convert';
import 'package:football_live/core/errors/failure.dart';
import 'package:football_live/data/models/match_response_model.dart';
import 'package:http/http.dart' as http;


abstract class MatchRemoteDataSource {
  Future<MatchesResponseModel> getMatches();
}

class MatchRemoteDataSourceImpl implements MatchRemoteDataSource {
  final http.Client client;
  final String baseUrl;

  MatchRemoteDataSourceImpl({required this.client, required this.baseUrl});

  @override
  Future<MatchesResponseModel> getMatches() async {
    try {
      // In a real app, you'd make an actual API call
      // For now, we'll use the JSON you provided
      
      final response = await client.get(Uri.parse(baseUrl));
      if (response.statusCode == 200) {
        return MatchesResponseModel.fromJson(json.decode(response.body));
      } else {
        throw ServerFailure('Failed to load matches');
      }
      
      // Mock response using your JSON data
    
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }
}