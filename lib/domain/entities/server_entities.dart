import 'package:equatable/equatable.dart';

class ServerEntity extends Equatable {
  final String name;
  final String streamUrl;

  const ServerEntity({
    required this.name,
    required this.streamUrl,
  });

  @override
  List<Object?> get props => [name, streamUrl];
}