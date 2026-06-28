// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class GetEventoStruct extends BaseStruct {
  GetEventoStruct({
    String? token,
    int? idEvento,
    String? descricao,
    int? status,
    String? dtIniciocad,
    String? dtFimcad,
    int? idCliente,
    String? local,
    String? data,
    String? imagem,
  })  : _token = token,
        _idEvento = idEvento,
        _descricao = descricao,
        _status = status,
        _dtIniciocad = dtIniciocad,
        _dtFimcad = dtFimcad,
        _idCliente = idCliente,
        _local = local,
        _data = data,
        _imagem = imagem;

  // "token" field.
  String? _token;
  String get token => _token ?? '';
  set token(String? val) => _token = val;

  bool hasToken() => _token != null;

  // "id_evento" field.
  int? _idEvento;
  int get idEvento => _idEvento ?? 0;
  set idEvento(int? val) => _idEvento = val;

  void incrementIdEvento(int amount) => idEvento = idEvento + amount;

  bool hasIdEvento() => _idEvento != null;

  // "descricao" field.
  String? _descricao;
  String get descricao => _descricao ?? '';
  set descricao(String? val) => _descricao = val;

  bool hasDescricao() => _descricao != null;

  // "status" field.
  int? _status;
  int get status => _status ?? 0;
  set status(int? val) => _status = val;

  void incrementStatus(int amount) => status = status + amount;

  bool hasStatus() => _status != null;

  // "dt_iniciocad" field.
  String? _dtIniciocad;
  String get dtIniciocad => _dtIniciocad ?? '';
  set dtIniciocad(String? val) => _dtIniciocad = val;

  bool hasDtIniciocad() => _dtIniciocad != null;

  // "dt_fimcad" field.
  String? _dtFimcad;
  String get dtFimcad => _dtFimcad ?? '';
  set dtFimcad(String? val) => _dtFimcad = val;

  bool hasDtFimcad() => _dtFimcad != null;

  // "id_cliente" field.
  int? _idCliente;
  int get idCliente => _idCliente ?? 0;
  set idCliente(int? val) => _idCliente = val;

  void incrementIdCliente(int amount) => idCliente = idCliente + amount;

  bool hasIdCliente() => _idCliente != null;

  // "local" field.
  String? _local;
  String get local => _local ?? '';
  set local(String? val) => _local = val;

  bool hasLocal() => _local != null;

  // "data" field.
  String? _data;
  String get data => _data ?? '';
  set data(String? val) => _data = val;

  bool hasData() => _data != null;

  // "imagem" field.
  String? _imagem;
  String get imagem => _imagem ?? '';
  set imagem(String? val) => _imagem = val;

  bool hasImagem() => _imagem != null;

  static GetEventoStruct fromMap(Map<String, dynamic> data) => GetEventoStruct(
        token: data['token'] as String?,
        idEvento: castToType<int>(data['id_evento']),
        descricao: data['descricao'] as String?,
        status: castToType<int>(data['status']),
        dtIniciocad: data['dt_iniciocad'] as String?,
        dtFimcad: data['dt_fimcad'] as String?,
        idCliente: castToType<int>(data['id_cliente']),
        local: data['local'] as String?,
        data: data['data'] as String?,
        imagem: data['imagem'] as String?,
      );

  static GetEventoStruct? maybeFromMap(dynamic data) => data is Map
      ? GetEventoStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'token': _token,
        'id_evento': _idEvento,
        'descricao': _descricao,
        'status': _status,
        'dt_iniciocad': _dtIniciocad,
        'dt_fimcad': _dtFimcad,
        'id_cliente': _idCliente,
        'local': _local,
        'data': _data,
        'imagem': _imagem,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'token': serializeParam(
          _token,
          ParamType.String,
        ),
        'id_evento': serializeParam(
          _idEvento,
          ParamType.int,
        ),
        'descricao': serializeParam(
          _descricao,
          ParamType.String,
        ),
        'status': serializeParam(
          _status,
          ParamType.int,
        ),
        'dt_iniciocad': serializeParam(
          _dtIniciocad,
          ParamType.String,
        ),
        'dt_fimcad': serializeParam(
          _dtFimcad,
          ParamType.String,
        ),
        'id_cliente': serializeParam(
          _idCliente,
          ParamType.int,
        ),
        'local': serializeParam(
          _local,
          ParamType.String,
        ),
        'data': serializeParam(
          _data,
          ParamType.String,
        ),
        'imagem': serializeParam(
          _imagem,
          ParamType.String,
        ),
      }.withoutNulls;

  static GetEventoStruct fromSerializableMap(Map<String, dynamic> data) =>
      GetEventoStruct(
        token: deserializeParam(
          data['token'],
          ParamType.String,
          false,
        ),
        idEvento: deserializeParam(
          data['id_evento'],
          ParamType.int,
          false,
        ),
        descricao: deserializeParam(
          data['descricao'],
          ParamType.String,
          false,
        ),
        status: deserializeParam(
          data['status'],
          ParamType.int,
          false,
        ),
        dtIniciocad: deserializeParam(
          data['dt_iniciocad'],
          ParamType.String,
          false,
        ),
        dtFimcad: deserializeParam(
          data['dt_fimcad'],
          ParamType.String,
          false,
        ),
        idCliente: deserializeParam(
          data['id_cliente'],
          ParamType.int,
          false,
        ),
        local: deserializeParam(
          data['local'],
          ParamType.String,
          false,
        ),
        data: deserializeParam(
          data['data'],
          ParamType.String,
          false,
        ),
        imagem: deserializeParam(
          data['imagem'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'GetEventoStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is GetEventoStruct &&
        token == other.token &&
        idEvento == other.idEvento &&
        descricao == other.descricao &&
        status == other.status &&
        dtIniciocad == other.dtIniciocad &&
        dtFimcad == other.dtFimcad &&
        idCliente == other.idCliente &&
        local == other.local &&
        data == other.data &&
        imagem == other.imagem;
  }

  @override
  int get hashCode => const ListEquality().hash([
        token,
        idEvento,
        descricao,
        status,
        dtIniciocad,
        dtFimcad,
        idCliente,
        local,
        data,
        imagem
      ]);
}

GetEventoStruct createGetEventoStruct({
  String? token,
  int? idEvento,
  String? descricao,
  int? status,
  String? dtIniciocad,
  String? dtFimcad,
  int? idCliente,
  String? local,
  String? data,
  String? imagem,
}) =>
    GetEventoStruct(
      token: token,
      idEvento: idEvento,
      descricao: descricao,
      status: status,
      dtIniciocad: dtIniciocad,
      dtFimcad: dtFimcad,
      idCliente: idCliente,
      local: local,
      data: data,
      imagem: imagem,
    );
