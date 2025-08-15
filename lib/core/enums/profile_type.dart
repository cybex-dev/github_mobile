import 'package:drift/drift.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum()
enum ProfileType {
  @JsonValue('User')
  user,
  @JsonValue('Organization')
  organization,
}