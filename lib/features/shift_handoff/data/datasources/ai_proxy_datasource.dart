import 'package:dio/dio.dart';
import '../../domain/entities/entities.dart';

class AiProxyDatasource {
  AiProxyDatasource(this.dio);
  final Dio dio;

  /// Sends no name, MRN or birth date. Free text can still contain names,
  /// so use synthetic notes only.
  Future<Object?> check(String note, PatientSummary p) async {
    if (dio.options.baseUrl.isEmpty) throw StateError('AI proxy not configured');
    final res = await dio.post<Object?>('/check', data: {
      'note': note,
      'allergies': p.allergyText,
      'medications': p.medications,
      'refused': p.refused,
      'openTasks': p.openTasks,
      'observations': p.observations,
    });
    return res.data;
  }
}
