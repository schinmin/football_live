import 'package:flutter/material.dart';
import 'package:dartz/dartz.dart';
import 'package:football_live/core/errors/failure.dart';
import 'package:football_live/domain/entities/match_entities.dart';
import '../../domain/usecases/get_matches.dart';

class MatchProvider extends ChangeNotifier {
  final GetTodayMatches getTodayMatches;
  final GetTomorrowMatches getTomorrowMatches;
  final GetLiveMatches getLiveMatches;

  List<MatchEntity> _todayMatches = [];
  List<MatchEntity> _tomorrowMatches = [];
  List<MatchEntity> _liveMatches = [];
  bool _isLoading = false;
  String? _errorMessage;
  int _selectedTabIndex = 0;

  MatchProvider({
    required this.getTodayMatches,
    required this.getTomorrowMatches,
    required this.getLiveMatches,
  });

  List<MatchEntity> get todayMatches => _todayMatches;
  List<MatchEntity> get tomorrowMatches => _tomorrowMatches;
  List<MatchEntity> get liveMatches => _liveMatches;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  int get selectedTabIndex => _selectedTabIndex;

  set selectedTabIndex(int index) {
    _selectedTabIndex = index;
    notifyListeners();
  }

  Future<void> loadMatches() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final results = await Future.wait([
        getTodayMatches(),
        getTomorrowMatches(),
        getLiveMatches(),
      ]);

      _handleResult(results[0], (matches) => _todayMatches = matches);
      _handleResult(results[1], (matches) => _tomorrowMatches = matches);
      _handleResult(results[2], (matches) => _liveMatches = matches);
    } catch (e) {
      _errorMessage = 'Unexpected error occurred';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void _handleResult(
    Either<Failure, List<MatchEntity>> result,
    Function(List<MatchEntity>) onSuccess,
  ) {
    result.fold(
      (failure) => _errorMessage = failure.message,
      (matches) => onSuccess(matches),
    );
  }
}