import 'package:get_it/get_it.dart';
import '../../features/shift_handoff/data/datasources/ai_proxy_datasource.dart';
import '../../features/shift_handoff/data/repositories/handoff_repository_impl.dart';
import '../../features/shift_handoff/domain/repositories/handoff_repository.dart';
import '../database/app_database.dart';
import '../network/dio_client.dart';

final sl = GetIt.instance;

void setupDependencies() {
  sl.registerSingleton(AppDatabase());
  sl.registerSingleton<HandoffRepository>(
      HandoffRepositoryImpl(sl(), AiProxyDatasource(buildDio())));
}
