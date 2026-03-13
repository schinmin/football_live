

import 'package:dartz/dartz.dart';
import 'package:football_live/core/errors/failure.dart';
import 'package:football_live/domain/entities/match_entities.dart';

abstract class MatchRepository {
  Future<Either<Failure, List<MatchEntity>>> getTodayMatches();
  Future<Either<Failure, List<MatchEntity>>> getTomorrowMatches();
  Future<Either<Failure, List<MatchEntity>>> getLiveMatches();
}