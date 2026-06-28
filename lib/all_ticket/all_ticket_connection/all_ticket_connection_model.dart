import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/backend/schema/structs/index.dart';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'all_ticket_connection_widget.dart' show AllTicketConnectionWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AllTicketConnectionModel
    extends FlutterFlowModel<AllTicketConnectionWidget> {
  ///  Local state fields for this page.

  String? atestea;

  bool desativ = false;

  int? validaindex = 1;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - getDevice] action in AllTicketConnection widget.
  String? deviceName;
  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // State field(s) for TextFieldDigitarSerial widget.
  FocusNode? textFieldDigitarSerialFocusNode;
  TextEditingController? textFieldDigitarSerialTextController;
  String? Function(BuildContext, String?)?
      textFieldDigitarSerialTextControllerValidator;
  // State field(s) for CheckboxA widget.
  bool? checkboxAValue;
  // State field(s) for CheckboxB widget.
  bool? checkboxBValue;
  // State field(s) for CheckboxC widget.
  bool? checkboxCValue1;
  // State field(s) for CheckboxD widget.
  bool? checkboxDValue1;
  // State field(s) for CheckboxC widget.
  bool? checkboxCValue2;
  // State field(s) for CheckboxD widget.
  bool? checkboxDValue2;
  // State field(s) for TextColetor widget.
  FocusNode? textColetorFocusNode;
  TextEditingController? textColetorTextController;
  String? Function(BuildContext, String?)? textColetorTextControllerValidator;
  // Stores action output result for [Backend Call - API (PostGerarToken)] action in Buttondeconectar widget.
  ApiCallResponse? apiAllVipResult;
  // Stores action output result for [Backend Call - API (GetColetor)] action in Buttondeconectar widget.
  ApiCallResponse? resultColetor;
  // Stores action output result for [Backend Call - API (PostInsereColetor)] action in Buttondeconectar widget.
  ApiCallResponse? apiResulttuv;
  // Stores action output result for [Backend Call - API (GetColetor)] action in Buttondeconectar widget.
  ApiCallResponse? resultColetor2;
  // State field(s) for emailAddress widget.
  FocusNode? emailAddressFocusNode;
  TextEditingController? emailAddressTextController;
  String? Function(BuildContext, String?)? emailAddressTextControllerValidator;
  // State field(s) for password widget.
  FocusNode? passwordFocusNode;
  TextEditingController? passwordTextController;
  late bool passwordVisibility;
  String? Function(BuildContext, String?)? passwordTextControllerValidator;

  @override
  void initState(BuildContext context) {
    passwordVisibility = false;
  }

  @override
  void dispose() {
    textFieldDigitarSerialFocusNode?.dispose();
    textFieldDigitarSerialTextController?.dispose();

    textColetorFocusNode?.dispose();
    textColetorTextController?.dispose();

    emailAddressFocusNode?.dispose();
    emailAddressTextController?.dispose();

    passwordFocusNode?.dispose();
    passwordTextController?.dispose();
  }
}
