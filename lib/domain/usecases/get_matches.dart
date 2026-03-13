import 'package:dartz/dartz.dart';
import 'package:football_live/core/errors/failure.dart';
import 'package:football_live/domain/entities/match_entities.dart';
import 'package:football_live/domain/repositories/match_repository.dart';

class GetTodayMatches {
  final MatchRepository repository;

  GetTodayMatches(this.repository);

  Future<Either<Failure, List<MatchEntity>>> call() {
    return repository.getTodayMatches();
  }
}

class GetTomorrowMatches {
  final MatchRepository repository;

  GetTomorrowMatches(this.repository);

  Future<Either<Failure, List<MatchEntity>>> call() {
    return repository.getTomorrowMatches();
  }
}

class GetLiveMatches {
  final MatchRepository repository;

  GetLiveMatches(this.repository);

  Future<Either<Failure, List<MatchEntity>>> call() {
    return repository.getLiveMatches();
  }
}