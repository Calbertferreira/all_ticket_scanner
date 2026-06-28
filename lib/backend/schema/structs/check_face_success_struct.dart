// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CheckFaceSuccessStruct extends BaseStruct {
  CheckFaceSuccessStruct({
    bool? recognized,
    int? pessoaId,
    String? nome,
    int? status,
    double? similarity,
    String? message,
  })  : _recognized = recognized,
        _pessoaId = pessoaId,
        _nome = nome,
        _status = status,
        _similarity = similarity,
        _message = message;

  // "recognized" field.
  bool? _recognized;
  bool get recognized => _recognized ?? false;
  set recognized(bool? val) => _recognized = val;

  bool hasRecognized() => _recognized != null;

  // "pessoa_id" field.
  int? _pessoaId;
  int get pessoaId => _pessoaId ?? 0;
  set pessoaId(int? val) => _pessoaId = val;

  void incrementPessoaId(int amount) => pessoaId = pessoaId + amount;

  bool hasPessoaId() => _pessoaId != null;

  // "nome" field.
  String? _nome;
  String get nome => _nome ?? '';
  set nome(String? val) => _nome = val;

  bool hasNome() => _nome != null;

  // "status" field.
  int? _status;
  int get status => _status ?? 0;
  set status(int? val) => _status = val;

  void incrementStatus(int amount) => status = status + amount;

  bool hasStatus() => _status != null;

  // "similarity" field.
  double? _similarity;
  double get similarity => _similarity ?? 0.0;
  set similarity(double? val) => _similarity = val;

  void incrementSimilarity(double amount) => similarity = similarity + amount;

  bool hasSimilarity() => _similarity != null;

  // "message" field.
  String? _message;
  String get message => _message ?? '';
  set message(String? val) => _message = val;

  bool hasMessage() => _message != null;

  static CheckFaceSuccessStruct fromMap(Map<String, dynamic> data) =>
      CheckFaceSuccessStruct(
        recognized: data['recognized'] as bool?,
        pessoaId: castToType<int>(data['pessoa_id']),
        nome: data['nome'] as String?,
        status: castToType<int>(data['status']),
        similarity: castToType<double>(data['similarity']),
        message: data['message'] as String?,
      );

  static CheckFaceSuccessStruct? maybeFromMap(dynamic data) => data is Map
      ? CheckFaceSuccessStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'recognized': _recognized,
        'pessoa_id': _pessoaId,
        'nome': _nome,
        'status': _status,
        'similarity': _similarity,
        'message': _message,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'recognized': serializeParam(
          _recognized,
          ParamType.bool,
        ),
        'pessoa_id': serializeParam(
          _pessoaId,
          ParamType.int,
        ),
        'nome': serializeParam(
          _nome,
          ParamType.String,
        ),
        'status': serializeParam(
          _status,
          ParamType.int,
        ),
        'similarity': serializeParam(
          _similarity,
          ParamType.double,
        ),
        'message': serializeParam(
          _message,
          ParamType.String,
        ),
      }.withoutNulls;

  static CheckFaceSuccessStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      CheckFaceSuccessStruct(
        recognized: deserializeParam(
          data['recognized'],
          ParamType.bool,
          false,
        ),
        pessoaId: deserializeParam(
          data['pessoa_id'],
          ParamType.int,
          false,
        ),
        nome: deserializeParam(
          data['nome'],
          ParamType.String,
          false,
        ),
        status: deserializeParam(
          data['status'],
          ParamType.int,
          false,
        ),
        similarity: deserializeParam(
          data['similarity'],
          ParamType.double,
          false,
        ),
        message: deserializeParam(
          data['message'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'CheckFaceSuccessStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is CheckFaceSuccessStruct &&
        recognized == other.recognized &&
        pessoaId == other.pessoaId &&
        nome == other.nome &&
        status == other.status &&
        similarity == other.similarity &&
        message == other.message;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([recognized, pessoaId, nome, status, similarity, message]);
}

CheckFaceSuccessStruct createCheckFaceSuccessStruct({
  bool? recognized,
  int? pessoaId,
  String? nome,
  int? status,
  double? similarity,
  String? message,
}) =>
    CheckFaceSuccessStruct(
      recognized: recognized,
      pessoaId: pessoaId,
      nome: nome,
      status: status,
      similarity: similarity,
      message: message,
    );
