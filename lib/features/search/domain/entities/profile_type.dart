import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum()
enum ProfileType {
  @JsonValue('User')
  user,
  @JsonValue('Organisation')
  organisation,
}
