import 'package:equatable/equatable.dart';

class ServerModel extends Equatable {
  final String name;
  final String streamUrl;

  const ServerModel({
    required this.name,
    required this.streamUrl,
  });

  factory ServerModel.fromJson(Map<String, dynamic> json) {
    return ServerModel(
      name: json['name'] ?? '',
      streamUrl: json['stream_url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'stream_url': streamUrl,
    };
  }

  @override
  List<Object?> get props => [name, streamUrl];
}