import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/app_theme.dart';
import 'package:flutter_application_1/app_background.dart';
import 'package:flutter_application_1/download_helper.dart';
import 'package:flutter_application_1/home_nav_button.dart';
import 'package:flutter_application_1/kindspark_logo.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class CertificateScreen extends StatefulWidget {
  const CertificateScreen({super.key});

  @override
  State<CertificateScreen> createState() => _CertificateScreenState();
}

class _CertificateScreenState extends State<CertificateScreen> {
  String? _recipientName;
  bool _loadingName = true;

  @override
  void initState() {
    super.initState();
    _loadRecipientName();
  }

  Future<void> _loadRecipientName() async {
    final user = FirebaseAuth.instance.currentUser;
    String? name;
    if (user != null) {
      try {
        final userDoc = await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .get();
        final data = userDoc.data();
        final fullName = (data?['fullName'] as String?)?.trim();
        final username = (data?['username'] as String?)?.trim();
        name = (fullName != null && fullName.isNotEmpty)
            ? fullName
            : (username != null && username.isNotEmpty)
                ? username
                : user.email;
      } catch (_) {
        name = user.email;
      }
    }
    if (!mounted) return;
    setState(() {
      _recipientName = name ?? 'Volunteer';
      _loadingName = false;
    });
  }

  Future<Uint8List> _buildCertificatePdf(PdfPageFormat format) async {
    final pdf = pw.Document();
    final recipient = _recipientName ?? 'Volunteer';

    pdf.addPage(
      pw.Page(
        pageFormat: format,
        build: (pw.Context context) => pw.Center(
          child: pw.Column(
            mainAxisAlignment: pw.MainAxisAlignment.center,
            children: [
              pw.Text('KindSpark',
                  style:
                      pw.TextStyle(fontSize: 28, fontWeight: pw.FontWeight.bold)),
              pw.Text('Spread kindness, connect better',
                  style: pw.TextStyle(fontSize: 16)),
              pw.SizedBox(height: 20),
              pw.Text('CERTIFICATE OF APPRECIATION',
                  style:
                      pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 20),
              pw.Text('Awarded to', style: pw.TextStyle(fontSize: 16)),
              pw.Text(recipient,
                  style:
                      pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 20),
              pw.Text(
                  'Thank you for your valuable contribution, dedication, and service.',
                  textAlign: pw.TextAlign.center),
              pw.SizedBox(height: 20),
              pw.Text(
                  'With deep gratitude for your commitment to our community.',
                  textAlign: pw.TextAlign.center),
              pw.SizedBox(height: 40),
              pw.Text('Authorized Signature: Iris'),
              pw.Text('Founder/Director'),
              pw.SizedBox(height: 20),
              pw.Text('Date: ${DateFormat.yMMMd().format(DateTime.now())}'),
              pw.Text('Volunteer Coordinator'),
            ],
          ),
        ),
      ),
    );

    return pdf.save();
  }

  String get _fileName {
    final safeName = (_recipientName ?? 'volunteer')
        .trim()
        .replaceAll(RegExp(r'[^A-Za-z0-9]+'), '_');
    return 'KindSpark_Certificate_$safeName.pdf';
  }

  Future<void> _downloadCertificate(BuildContext context) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('You must be logged in to download a certificate.')),
      );
      return;
    }

    final bytes = await _buildCertificatePdf(PdfPageFormat.a4);

    final savedPath = await saveBytesToAndroidDownloads(
      fileName: _fileName,
      bytes: bytes,
    );

    if (savedPath != null) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Certificate saved to your Downloads folder.')),
      );
      return;
    }

    await Printing.sharePdf(bytes: bytes, filename: _fileName);

    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Certificate "$_fileName" is ready.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Column(
          children: [
            const KindSparkLogo(),
            const SizedBox(height: 12),
            Text('Certificate',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.deepPink,
                      fontSize: 22,
                    )),
            const SizedBox(height: 16),
            Expanded(
              child: _loadingName
                  ? const Center(child: CircularProgressIndicator())
                  : Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.textDark, width: 1.5),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: PdfPreview(
                        build: _buildCertificatePdf,
                        canChangeOrientation: false,
                        canChangePageFormat: false,
                        canDebug: false,
                        allowPrinting: false,
                        allowSharing: false,
                        useActions: false,
                        pdfPreviewPageDecoration: const BoxDecoration(),
                      ),
                    ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _loadingName ? null : () => _downloadCertificate(context),
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryPink),
                child: const Text('Download Certificate'),
              ),
            ),
            const SizedBox(height: 12),
            HomeNavButton(onTap: () => Navigator.of(context).popUntil((route) => route.isFirst)),
            
          ],
        ),
      ),
    );
  }
}
