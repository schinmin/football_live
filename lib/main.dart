import 'package:flutter/material.dart';
import 'package:football_live/core/constants/api_constants.dart';
import 'package:football_live/core/networks/network_info.dart';
import 'package:football_live/data/datasources/remote_data_sources.dart';
import 'package:football_live/data/repositories/match_repositories_impl.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'core/theme/app_theme.dart';

import 'domain/usecases/get_matches.dart';
import 'presentation/providers/match_provider.dart';
import 'presentation/pages/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => MatchProvider(
            getTodayMatches: GetTodayMatches(_createRepository()),
            getTomorrowMatches: GetTomorrowMatches(_createRepository()),
            getLiveMatches: GetLiveMatches(_createRepository()),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Live Football',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        home: const HomePage(),
      ),
    );
  }

  MatchRepositoryImpl _createRepository() {
    final client = http.Client();
    final remoteDataSource = MatchRemoteDataSourceImpl(
      client: client,
      baseUrl: ApiConstants.baseUrl, // Replace with your actual API URL
    );
    final networkInfo = NetworkInfoImpl(InternetConnectionChecker.instance);
    
    return MatchRepositoryImpl(
      remoteDataSource: remoteDataSource,
      networkInfo: networkInfo,
    );
  }
}