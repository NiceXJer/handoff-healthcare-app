import 'dart:convert';
import 'package:flutter/services.dart';

/// Reads a bundled FHIR R4 Bundle. Swap for a FHIR server GET later.
class FhirRemoteDatasource {
  Future<Map<String, dynamic>> fetchBundle() async => jsonDecode(
      await rootBundle.loadString('assets/fhir/bundle.json')) as Map<String, dynamic>;
}
