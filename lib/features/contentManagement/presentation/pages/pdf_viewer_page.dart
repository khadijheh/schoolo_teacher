

import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:schoolo_teacher/core/widgets/custom_app_bar.dart';

class SfPdfViewerPage extends StatelessWidget {
  final String fileUrl;

  const SfPdfViewerPage({super.key, required this.fileUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: CustomAppBar(title: 'PDF Viewer'),
      body: SfPdfViewer.network(
        pageSpacing:2,
        fileUrl,
        enableDoubleTapZooming: true,
        enableTextSelection: true,
        canShowScrollHead: true,
        canShowScrollStatus: true,
        pageLayoutMode: PdfPageLayoutMode.single,
        scrollDirection: PdfScrollDirection.vertical,
        onDocumentLoaded: (PdfDocumentLoadedDetails details) {
          debugPrint(
            'PDF document loaded: ${details.document.pages.count} pages',
          );
        },
        onDocumentLoadFailed: (PdfDocumentLoadFailedDetails details) {
          debugPrint('Failed to load document: ${details.error}');
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to load PDF: ${details.error}')),
          );
        },
        onPageChanged: (PdfPageChangedDetails details) {
          debugPrint('Page changed to: ${details.newPageNumber}');
        },
      ),
    );
  }
}
