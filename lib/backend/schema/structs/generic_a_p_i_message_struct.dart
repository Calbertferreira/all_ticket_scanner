// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class GenericAPIMessageStruct extends BaseStruct {
  GenericAPIMessageStruct({
    String? message,
  }) : _message = message;

  // "message" field.
  String? _message;
  String get message => _message ?? '';
  set message(String? val) => _message = val;

  bool hasMessage() => _message != null;

  static GenericAPIMessageStruct fromMap(Map<String, dynamic> data) =>
      GenericAPIMessageStruct(
        message: data['message'] as String?,
      );

  static GenericAPIMessageStruct? maybeFromMap(dynamic data) => data is Map
      ? GenericAPIMessageStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'message': _message,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'message': serializeParam(
          _message,
          ParamType.String,
        ),
      }.withoutNulls;

  static GenericAPIMessageStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      GenericAPIMessageStruct(
        message: deserializeParam(
          data['message'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'GenericAPIMessageStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is GenericAPIMessageStruct && message == other.message;
  }

  @override
  int get hashCode => const ListEquality().hash([message]);
}

GenericAPIMessageStruct createGenericAPIMessageStruct({
  String? message,
}) =>
    GenericAPIMessageStruct(
      message: message,
    );
