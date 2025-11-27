import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PDFViewer extends StatelessWidget {
  String path;
  PDFViewer({required this.path});

  late final pdfPinchController = PdfControllerPinch(
    document: PdfDocument.openAsset(path),
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PdfViewPinch(controller: pdfPinchController)
    );
  }

}