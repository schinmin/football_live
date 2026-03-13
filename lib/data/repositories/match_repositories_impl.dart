import 'package:dartz/dartz.dart';
import 'package:football_live/core/errors/failure.dart';
import 'package:football_live/core/networks/network_info.dart';
import 'package:football_live/data/datasources/remote_data_sources.dart';
import 'package:football_live/data/models/match_model.dart';
import 'package:football_live/data/models/server_model.dart';
import 'package:football_live/domain/entities/match_entities.dart';
import 'package:football_live/domain/entities/server_entities.dart';
import 'package:football_live/domain/repositories/match_repository.dart';

class MatchRepositoryImpl implements MatchRepository {
  final MatchRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  MatchRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<MatchEntity>>> getTodayMatches() async {
    if (await networkInfo.isConnected) {
      try {
        final matchesResponse = await remoteDataSource.getMatches();
        return Right(matchesResponse.today.map((model) => model.toEntity()).toList());
      } catch (e) {
        return Left(ServerFailure(e.toString()));
      }
    } else {
      return Left(NetworkFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, List<MatchEntity>>> getTomorrowMatches() async {
    if (await networkInfo.isConnected) {
      try {
        final matchesResponse = await remoteDataSource.getMatches();
        return Right(matchesResponse.tomorrow.map((model) => model.toEntity()).toList());
      } catch (e) {
        return Left(ServerFailure(e.toString()));
      }
    } else {
      return Left(NetworkFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, List<MatchEntity>>> getLiveMatches() async {
    if (await networkInfo.isConnected) {
      try {
        final matchesResponse = await remoteDataSource.getMatches();
        return Right(matchesResponse.liveMatches.map((model) => model.toEntity()).toList());
      } catch (e) {
        return Left(ServerFailure(e.toString()));
      }
    } else {
      return Left(NetworkFailure('No internet connection'));
    }
  }
}

// Extension to convert model to entity
extension MatchModelToEntity on MatchModel {
  MatchEntity toEntity() {
    return MatchEntity(
      matchTime: matchTime,
      matchStatus: matchStatus,
      homeTeamName: homeTeamName,
      homeTeamLogo: homeTeamLogo,
      awayTeamName: awayTeamName,
      awayTeamLogo: awayTeamLogo,
      leagueName: leagueName,
      servers: servers.map((s) => s.toEntity()).toList(),
    );
  }
}

extension ServerModelToEntity on ServerModel {
  ServerEntity toEntity() {
    return ServerEntity(
      name: name,
      streamUrl: streamUrl,
    );
  }
}