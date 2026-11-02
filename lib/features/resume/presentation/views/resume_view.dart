

import 'package:file_saver/file_saver.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:printing/printing.dart';

class ResumeView extends StatefulWidget {
  const ResumeView({super.key});

  @override
  State<ResumeView> createState() => _ResumeViewState();
}

class _ResumeViewState extends State<ResumeView> {
  static const String _resumeAsset =
      'assets/resume/pdf/Karan_Chopra_Resume_10_30_2026.pdf';

  static const String _resumeFileName =
      'Karan_Chopra_Resume_10_30_2026';

  late final Future<Uint8List> _resumeBytes;

  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _resumeBytes = _loadResume();
  }

  Future<Uint8List> _loadResume() async {
    final data = await rootBundle.load(_resumeAsset);
    return data.buffer.asUint8List();
  }


  Future<void> _downloadResume() async {
    if (_isSaving) return;

    setState(() => _isSaving = true);

    try {
      final bytes = await _resumeBytes;

      await FileSaver.instance.saveAs(
        name: _resumeFileName,
        bytes: bytes,
        fileExtension: 'pdf',
        mimeType: MimeType.pdf,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            backgroundColor: Colors.green.shade700,
            duration: const Duration(seconds: 3),
            content: const Row(
              children: [
                Icon(Icons.check_circle_outline, color: Colors.white),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Resume saved successfully!',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Unable to save resume: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Resume'),
        actions: [
          IconButton(
            tooltip: 'Download Resume',
            onPressed: _isSaving ? null : _downloadResume,
            icon: _isSaving
                ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
                : const Icon(Icons.download_outlined),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: FutureBuilder<Uint8List>(
        future: _resumeBytes,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError || !snapshot.hasData) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.picture_as_pdf_outlined,
                      size: 48,
                      color: colors.error,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Unable to load resume PDF.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () => setState(() {
                        _resumeBytes = _loadResume();
                      }),
                      child: const Text('Try Again'),
                    ),
                  ],
                ),
              ),
            );
          }

          final bytes = snapshot.data!;

          return PdfPreview(
            build: (_) async => bytes,
            pdfFileName: 'Karan_Chopra_Resume.pdf',
            allowPrinting: true,
            allowSharing: true,
            canChangePageFormat: false,
            canChangeOrientation: false,
            canDebug: false,
          );
        },
      ),
    );
  }
}
