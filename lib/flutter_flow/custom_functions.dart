import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

String extractStoryHeading(
  String input,
  int pageNo,
) {
  final pages = input.split(RegExp(r'Page Number:\s*\d+'));
  if (pageNo < 1 || pageNo >= pages.length) return '';

  final pageContent = pages[pageNo].trim();

  final headingReg = RegExp(r'Heading:\s*(.+)');
  final match = headingReg.firstMatch(pageContent);
  if (match != null) {
    return match.group(1)!.trim();
  }
  return '';
}

String csvToText(FFUploadedFile uploadedFile) {
  if (uploadedFile.bytes == null || uploadedFile.bytes!.isEmpty) {
    return '';
  }

  return utf8.decode(uploadedFile.bytes!);
}

String? extractSales(String metrics) {
  final salesMatch = RegExp(r'"sales":\s*"([^"]+)"').firstMatch(metrics);
  if (salesMatch != null) {
    return salesMatch.group(1);
  }
  return null; // if no match found
}

String extractUnderperformingProductName(String input) {
  final regex = RegExp(r'^Product:\s*(.+)', multiLine: true);
  final match = regex.firstMatch(input);
  return match != null ? match.group(1)?.trim() ?? '' : '';
}

String extractForecastConfidence(String input) {
  final lines = input.split('\n');
  for (final line in lines) {
    if (line.trim().toLowerCase().startsWith('confidence=')) {
      return line.split('=')[1].trim();
    }
  }
  return '';
}

String extractForecastPara(String input) {
  final lines = input.split('\n');
  for (final line in lines) {
    if (line.trim().toLowerCase().startsWith('paragraph=')) {
      return line.split('=')[1].trim();
    }
  }
  return '';
}

String? extractTrend(String metrics) {
  final trendMatch = RegExp(r'"trend":\s*"([^"]+)"').firstMatch(metrics);
  if (trendMatch != null) {
    return trendMatch.group(1);
  }
  return null;
}

String? extractOrders(String metrics) {
  final ordersMatch = RegExp(r'"orders":\s*(\d+)').firstMatch(metrics);
  if (ordersMatch != null) {
    return ordersMatch.group(1);
  }
  return null;
}

List<double> extractPieChartValues(String metrics) {
  final northMatch = RegExp(r'"north":\s*"₹?([\d,\.]+)"').firstMatch(metrics);
  final southMatch = RegExp(r'"south":\s*"₹?([\d,\.]+)"').firstMatch(metrics);
  final eastMatch = RegExp(r'"east":\s*"₹?([\d,\.]+)"').firstMatch(metrics);
  final westMatch = RegExp(r'"west":\s*"₹?([\d,\.]+)"').firstMatch(metrics);

  double parseValue(String? val) {
    if (val == null) return 0.0;
    return double.tryParse(val.replaceAll(',', '')) ?? 0.0;
  }

  return [
    parseValue(northMatch?.group(1)),
    parseValue(southMatch?.group(1)),
    parseValue(eastMatch?.group(1)),
    parseValue(westMatch?.group(1)),
  ];
}

String extractStoryEmoji(
  String input,
  int pageNo,
) {
  final pages = input.split(RegExp(r'Page Number:\s*\d+'));
  if (pageNo < 1 || pageNo >= pages.length) return '';

  final pageContent = pages[pageNo].trim();

  final emojiReg = RegExp(r'Emoji:\s*(.+)');
  final match = emojiReg.firstMatch(pageContent);
  if (match != null) {
    return match.group(1)!.trim();
  }
  return '';
}

String extractStoryImageDescription(
  String input,
  int pageNo,
) {
  final pages = input.split(RegExp(r'Page Number:\s*\d+'));
  if (pageNo < 1 || pageNo >= pages.length) return '';

  final pageContent = pages[pageNo].trim();

  final imageDescReg = RegExp(r'Image Description:\s*(.+)');
  final match = imageDescReg.firstMatch(pageContent);
  if (match != null) {
    return match.group(1)!.trim();
  }
  return '';
}

String extractStoryKeyMetric(
  String input,
  int pageNo,
) {
  final pages = input.split(RegExp(r'Page Number:\s*\d+'));
  if (pageNo < 1 || pageNo >= pages.length) return '';

  final pageContent = pages[pageNo].trim();

  final keyMetricReg = RegExp(r'Key Metric:\s*(.+)');
  final match = keyMetricReg.firstMatch(pageContent);
  if (match != null) {
    return match.group(1)!.trim();
  }
  return '';
}

String extractStorySummary(
  String input,
  int pageNo,
) {
  final pages = input.split(RegExp(r'Page Number:\s*\d+'));
  if (pageNo < 1 || pageNo >= pages.length) return '';

  final pageContent = pages[pageNo].trim();

  final summaryReg =
      RegExp(r'Summary:\s*((?:.|\n)*?)(?=(?:One-liner Feedback:|$))');
  final match = summaryReg.firstMatch(pageContent);
  if (match != null) {
    return match.group(1)!.trim();
  }
  return '';
}

String extractStoryOneLiner(
  String input,
  int pageNo,
) {
  final pages = input.split(RegExp(r'Page Number:\s*\d+'));
  if (pageNo < 1 || pageNo >= pages.length) return '';

  final pageContent = pages[pageNo].trim();

  final oneLinerReg = RegExp(r'One-liner Feedback:\s*(.+)');
  final match = oneLinerReg.firstMatch(pageContent);
  if (match != null) {
    return match.group(1)!.trim();
  }
  return '';
}

String? extractRegionSummary(String metrics) {
  final summaryMatch =
      RegExp(r'"region_summary":\s*"([^"]+)"').firstMatch(metrics);
  if (summaryMatch != null) {
    return summaryMatch.group(1);
  }
  return null;
}

String? extractTopCategory(String metrics) {
  final topProductMatch =
      RegExp(r'"top_product":\s*"([^"]+)"').firstMatch(metrics);
  if (topProductMatch != null) {
    return topProductMatch.group(1);
  }
  return null;
}

String databseToString(List<SalesDataRecord> salesData) {
  final buffer = StringBuffer();
  buffer.writeln(
      'product_name,category,sale_id,unit_price,total_amount,quantity,date,customer_name,payment_method,location');

  for (final record in salesData) {
    final productName = record.productName ?? '';
    final category = record.category ?? '';
    final saleId = record.saleId?.toString() ?? '';
    final unitPrice = record.unitPrice ?? '';
    final totalAmount = record.totalAmount ?? '';
    final quantity = record.quantity?.toString() ?? '';
    final date = record.date != null
        ? DateFormat("yyyy-MM-ddTHH:mm:ss").format(record.date!)
        : '';
    final customerName = record.customerName ?? '';
    final paymentMethod = record.paymentMethod ?? '';
    final location = record.location ?? '';

    buffer.writeln(
        '$productName,$category,$saleId,₹$unitPrice,₹$totalAmount,$quantity,$date,$customerName,$paymentMethod,$location');
  }

  return buffer.toString();
}

String extractForecastHeading(String input) {
  final lines = input.split('\n');
  for (final line in lines) {
    if (line.trim().toLowerCase().startsWith('heading=')) {
      return line.split('=')[1].trim();
    }
  }
  return '';
}

String extractUnderperformingProductIssueCopy(String input) {
  final regex = RegExp(r'^Issue:\s*(.+)', multiLine: true);
  final match = regex.firstMatch(input);
  return match != null ? match.group(1)?.trim() ?? '' : '';
}

String extractUnderperformingProductSuggestion(String input) {
  final regex = RegExp(r'^Suggestion:\s*(.+)', multiLine: true);
  final match = regex.firstMatch(input);
  return match != null ? match.group(1)?.trim() ?? '' : '';
}

String extractLumenStoryHeading(String input) {
  final headingRegex = RegExp(r'Heading:-\s*(.*)', caseSensitive: false);
  final match = headingRegex.firstMatch(input);
  if (match != null && match.groupCount >= 1) {
    return match.group(1)!.trim();
  }
  return '';
}

String extractLumenStoryContent(String input) {
  final contentRegex = RegExp(r'Content:-\s*((.|\n)*)', caseSensitive: false);
  final match = contentRegex.firstMatch(input);
  if (match != null && match.groupCount >= 1) {
    return match.group(1)!.trim();
  }
  return '';
}

String fixFormatting(String input) {
  // Regular expression to match common formatting symbols
  final formattingPattern = RegExp(r'[\\_*~`#>]+');

  // Remove formatting characters
  return input.replaceAll(formattingPattern, '').trim();
}
