// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:typed_data';
import 'package:camera/camera.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/uploaded_file.dart';

class FaceRecognitionCamera extends StatefulWidget {
  const FaceRecognitionCamera({
    super.key,
    this.width,
    this.height,
  });

  final double? width;
  final double? height;

  @override
  State<FaceRecognitionCamera> createState() => _FaceRecognitionCameraState();
}

class _FaceRecognitionCameraState extends State<FaceRecognitionCamera> {
  CameraController? _controller;
  FaceDetector? _faceDetector;

  @override
  void initState() {
    super.initState();
    _startCamera();
  }

  bool _processing = false;

  int _facesFound = 0;
  int _frameCount = 0;

  String _status = 'INICIANDO';
  String _debugInfo = 'SEM DADOS';

  int _stableFaceCount = 0;
  int _stableFrames = 0;

  bool _photoTaken = false;
  bool _takingPhoto = false;

  DateTime _lastProcess = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: (_controller == null || !_controller!.value.isInitialized)
          ? const Center(child: CircularProgressIndicator())
          : CameraPreview(_controller!),
    );
  }

  void logStep(String text) {
    if (!mounted) return;
    setState(() => _status = text);
  }

  void setDebug(String text) {
    if (!mounted) return;
    setState(() => _debugInfo = text);
  }

  Uint8List _convertYUV420ToNV21(CameraImage image) {
    final width = image.width;
    final height = image.height;

    final ySize = width * height;
    final nv21 = Uint8List(width * height * 3 ~/ 2);
    int index = 0;

    final yPlane = image.planes[0].bytes;
    for (int i = 0; i < ySize; i++) {
      nv21[index++] = yPlane[i];
    }

    final uPlane = image.planes[1].bytes;
    final vPlane = image.planes[2].bytes;

    final chromaHeight = height ~/ 2;
    final chromaWidth = width ~/ 2;

    for (int row = 0; row < chromaHeight; row++) {
      for (int col = 0; col < chromaWidth; col++) {
        final uvIndex = row * image.planes[1].bytesPerRow +
            col * (image.planes[1].bytesPerPixel ?? 1);

        nv21[index++] = vPlane[uvIndex];
        nv21[index++] = uPlane[uvIndex];
      }
    }

    return nv21;
  }

  Future<void> _startCamera() async {
    try {
      logStep('BUSCANDO CAMERAS');

      final cameras = await availableCameras();

      final frontCamera = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.front,
        orElse: () => cameras.first,
      );

      _controller = CameraController(
        frontCamera,
        ResolutionPreset.high,
        enableAudio: false,
      );

      await _controller!.initialize();

      if (!mounted) return;

      _faceDetector = FaceDetector(
        options: FaceDetectorOptions(
          performanceMode: FaceDetectorMode.fast,
          enableTracking: true,
          minFaceSize: 0.05,
        ),
      );

      await _controller!.startImageStream(_processCameraImage);

      logStep('STREAM INICIADO');
    } catch (e) {
      logStep('ERRO CAMERA: $e');
    }
  }

  Future<void> _processCameraImage(CameraImage image) async {
    _frameCount++;

    if (_processing) return;
    if (_faceDetector == null || _controller == null) return;

    final now = DateTime.now();
    if (now.difference(_lastProcess).inMilliseconds < 300) return;

    _lastProcess = now;
    _processing = true;

    try {
      final bytes = _convertYUV420ToNV21(image);

      final rotation = InputImageRotationValue.fromRawValue(
            _controller!.description.sensorOrientation,
          ) ??
          InputImageRotation.rotation0deg;

      final inputImage = InputImage.fromBytes(
        bytes: bytes,
        metadata: InputImageMetadata(
          size: Size(image.width.toDouble(), image.height.toDouble()),
          rotation: rotation,
          format: InputImageFormat.nv21,
          bytesPerRow: image.width,
        ),
      );

      final faces = await _faceDetector!.processImage(inputImage);
      final currentCount = faces.length;

      if (currentCount != _stableFaceCount) {
        _stableFaceCount = currentCount;
        _stableFrames = 0;
      } else {
        _stableFrames++;
      }

      if (!mounted) {
        _processing = false;
        return;
      }

      setState(() {
        _facesFound = _stableFaceCount;
        _status =
            'RAW: $currentCount | ESTÁVEL: $_stableFaceCount | FRAMES: $_stableFrames';
      });

      if (_stableFaceCount == 1 &&
          _stableFrames >= 10 &&
          !_takingPhoto &&
          !_photoTaken) {
        _takingPhoto = true;
        _photoTaken = true;

        _takePhoto();
      }
    } catch (e) {
      logStep('ERRO MLKIT: $e');
    } finally {
      _processing = false;
    }
  }

  Future<void> _takePhoto() async {
    try {
      logStep('CAPTURANDO FOTO');

      final xFile = await _controller!.takePicture();

      final bytes = await xFile.readAsBytes();

      final uploadedFile = FFUploadedFile(
        name: 'face.jpg',
        bytes: bytes,
      );

      final res = await BiofacialGroup.pOSTRecognizeCall.call(
        file: uploadedFile,
      );

      FFAppState().RespostaFacial = res.jsonBody.toString();
      final recognized = res.jsonBody['recognized'] == true;

      if (recognized) {
        logStep('RECONHECIDO');
      } else {
        logStep('NÃO RECONHECIDO');
      }
    } catch (e) {
      logStep('ERRO FOTO: $e');
    } finally {
      _takingPhoto = false;
      _stableFrames = 0;
      _photoTaken = false;
    }
  }
}
