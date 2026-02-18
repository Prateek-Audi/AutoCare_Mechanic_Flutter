import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:http/http.dart' as http;
import 'package:permission_handler/permission_handler.dart';

import '../../model/history_model.dart';
import '../../service/api/apiHelper.dart';
import '../../widgets/AppImage.dart';
import '../../widgets/utils.dart';

final box = GetStorage();

Future<void> generateInvoice(HistoryData details, invoiceId, double totalAmount) async {
  final pdf = pw.Document();

  final ByteData bytes = await rootBundle.load(AppImages.dasLogo);
  final Uint8List logoBytes = bytes.buffer.asUint8List();

  final customerName = "${details.user?.firstName ?? ''} ${details.user?.lastName ?? ''}";
  final customerMobile = details.user?.mobileNo ?? 'N/A';
  final customerEmail = details.user?.email ?? 'N/A';
  final registrationNumber = details.vehicleDetails?.registrationNumber ?? 'N/A';
  final orderNumber = details.orderNumber ?? 'N/A';

  pdf.addPage(
    pw.Page(
      build: (pw.Context context) {
        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Expanded(
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text("LAP-AUTOCARE SERVICES PRIVATE LIMITED",
                          style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 4),
                      pw.Text("103, Dev Shurti Complex, Nr Nalanda Hotel,\nMithakali Six Road, Navrangpura,\nAhmedabad, Gujarat - 380009",
                          style: pw.TextStyle(fontSize: 10)),
                      pw.Text("GSTIN  : 24AAECL0021H1Z6", style: pw.TextStyle(fontSize: 12)),
                      pw.Text("Pan : AAECL0021H", style: pw.TextStyle(fontSize: 12)),
                      pw.Text("Contact: +91-6355040854", style: pw.TextStyle(fontSize: 10)),
                      pw.Text("Email: LAPAUTOCARE.INDIA@GMAIL.COM", style: pw.TextStyle(fontSize: 10)),
                    ],
                  ),
                ),
                pw.Image(pw.MemoryImage(logoBytes), width: 80, height: 80),
              ],
            ),
            pw.SizedBox(height: 20),
            pw.Divider(),
            pw.SizedBox(height: 10),
            pw.Text("INVOICE", style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 10),
            pw.Text("Invoice Number: $invoiceId", style: pw.TextStyle(fontSize: 12)),
            pw.Text("Order Number: $orderNumber", style: pw.TextStyle(fontSize: 12)),
            pw.Text("Service Date: ${DateFormat('dd-MM-yyyy').format(details.createdAt ?? DateTime.now())}",
                style: pw.TextStyle(fontSize: 12)),
            pw.SizedBox(height: 20),
            pw.Text("Customer Details", style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 6),
            pw.Text("Name: $customerName", style: pw.TextStyle(fontSize: 12)),
            pw.Text("Contact: $customerMobile", style: pw.TextStyle(fontSize: 12)),
            pw.Text("Email: $customerEmail", style: pw.TextStyle(fontSize: 12)),
            pw.Text("Vehicle Registration No: $registrationNumber", style: pw.TextStyle(fontSize: 12)),
            pw.SizedBox(height: 20),
            pw.Text("Service Details", style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 10),
            pw.Table.fromTextArray(
              headers: ['Service Name', 'Spare Part Charge', 'Service Charge', 'Total (Rs)'],
              headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              data: details.vehicleService.map((item) {
                final name = item.vehicle?.name ?? 'N/A';
                final spare = item.sparePartCharge ?? 0;
                final service = item.serviceCharge ?? 0;
                final total = spare + service;
                return [name, spare.toString(), service.toString(), total.toString()];
              }).toList(),
            ),
            pw.SizedBox(height: 20),
            pw.Divider(),
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text("Total Amount:", style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
                pw.Text("Rs ${totalAmount.toStringAsFixed(2)}", style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
              ],
            ),
          ],
        );
      },
    ),
  );

  Uint8List pdfData = await pdf.save();
  await savePdfToDownload(pdfData, invoiceId, details);
}

Future<void> savePdfToDownload(
    Uint8List pdfData, String invoiceId, HistoryData details) async {
  // if (!await _requestStoragePermission()) {
  //   Utils.showToast("Permission denied to save file");
  //   return;
  // }

  try {
    String fileName = 'INV-$invoiceId.pdf';
    File? file;

    if (Platform.isAndroid) {
      final info = await DeviceInfoPlugin().androidInfo;
      final sdkInt = info.version.sdkInt;

      if (sdkInt >= 29) {
        // ✅ Scoped Storage: Save to app-specific Downloads
        final dir = await getExternalStorageDirectories(type: StorageDirectory.downloads);
        final downloadDir = dir?.first;
        file = File('${downloadDir!.path}/$fileName');
      } else {
        // Legacy (Android 9 and below)
        Directory dir = Directory('/storage/emulated/0/Download');
        file = File('${dir.path}/$fileName');
      }
    } else {
      // iOS – app documents directory
      final dir = await getApplicationDocumentsDirectory();
      file = File('${dir.path}/$fileName');
    }

    await file.writeAsBytes(pdfData, flush: true);

    if (await file.exists()) {
      final compressed = await compressPdfIfNeeded(file);
      await uploadInvoice(compressed, details.id);

      // ✅ Open saved PDF
      await OpenFile.open(file.path);
      Utils.showToast("PDF saved: ${file.path}");
    }
  } catch (e) {
    print("❌ Error writing PDF: $e");
    Utils.showToast("Failed to save PDF");
  }
}

Future<bool> _requestStoragePermission() async {
  if (Platform.isAndroid) {
    final info = await DeviceInfoPlugin().androidInfo;
    final sdkInt = info.version.sdkInt;

    debugPrint("permission--$sdkInt");
    if (sdkInt >= 33) {
      // No WRITE permission needed, just save in scoped storage
      return true;
    } else {
      return await Permission.storage.request().isGranted;
    }
  }
  return true;
}
Future<void> uploadInvoice(File file, String? id) async {

  if (file == null || id == null || id.isEmpty) {
    Utils.showToast('Invalid file or ID');
    return;
  }

  final headers = {
    HttpHeaders.contentTypeHeader: 'multipart/form-data',
    'Authorization': 'Bearer ${box.read('token')}',
  };

  final uri = Uri.parse('${ApiBaseHelper.baseUrl}vendor/upload/invoice');
  final request = http.MultipartRequest('POST', uri)
    ..fields['_id'] = id
    ..files.add(await http.MultipartFile.fromPath(
      'invoice_image',
      file.path,
      filename: file.path.split('/').last,
      contentType: DioMediaType('application', 'pdf'),
    ))
    ..headers.addAll(headers);

  try {
    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      debugPrint('✅ Invoice uploaded: ${file.path}');
    } else {
      debugPrint('❌ Upload failed: ${response.statusCode}');
      Utils.showToast('Upload failed. Try again.');
    }
  } catch (e) {
    debugPrint('❌ Upload error: $e');
    Utils.showToast('Something went wrong.');
  }
}
Future<File> compressPdfIfNeeded(File pdfFile) async {
  const maxSize = 5 * 1024 * 1024;

  if (pdfFile.lengthSync() > maxSize) {
    print('Compressing PDF...');
    // Add compression logic here (e.g., external service or compress embedded images)
  }
  return pdfFile;
}
