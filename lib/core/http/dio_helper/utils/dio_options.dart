import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:tf_dio_cache/tf_dio_cache.dart';

@lazySingleton
class DioOptions {
  Options call({bool forceRefresh = true, bool useCache = true}) {
    // No cache extras => interceptor skips read, write and stale-on-error.
    if (!useCache) return Options();
    return buildCacheOptions(
      const Duration(hours: 3),
      maxStale: const Duration(days: 7),
      forceRefresh: forceRefresh,
      options: Options(extra: {}),
    );
  }
}
