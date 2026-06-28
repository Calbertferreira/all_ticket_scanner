import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import 'modal_evento_widget.dart' show ModalEventoWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ModalEventoModel extends FlutterFlowModel<ModalEventoWidget> {
  ///  Local state fields for this component.

  bool? validado;

  String nomeParticipante = ' ';

  String mensagemErro = ' ';

  ///  State fields for stateful widgets in this component.

  bool isDataUploading_uploadDataQ49 = false;
  FFUploadedFile uploadedLocalFile_uploadDataQ49 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Stores action output result for [Backend Call - API (ChecarRostoNoEvento)] action in Button widget.
  ApiCallResponse? apiResultp8h;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
