import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String? message;

  const Failure({this.message});

  @override
  List<Object?> get props => [message];

  @override
  String toString() {
    return message ?? 'No message for this failrue: $runtimeType';
  }
}

class GeneralFailure extends Failure {
  const GeneralFailure({String? message}) : super(message: message);
}

class ServerFailure extends Failure {
  const ServerFailure({String? message}) : super(message: message);
}
