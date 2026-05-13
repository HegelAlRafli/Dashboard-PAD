import 'package:dio/dio.dart';
import 'package:dashboard_pad/features/dashboard/data/models/kecamatan_model.dart';
import 'package:dashboard_pad/features/dashboard/data/models/kelurahan_model.dart';
import 'package:dashboard_pad/features/dashboard/data/models/sppt_model.dart';
import 'package:dashboard_pad/features/dashboard/domain/entities/dashboard_entities.dart';
import 'package:dashboard_pad/features/dashboard/domain/repositories/dashboard_repository.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  DashboardRepositoryImpl({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: 'https://simpbb.technosmart.id/api/rpc',
              connectTimeout: const Duration(seconds: 15),
              receiveTimeout: const Duration(seconds: 30),
              headers: {'Content-Type': 'application/json'},
            ),
          );

  final Dio _dio;

  static const String _kdPropinsi = '51';

  /// Cache rows SPPT agar tidak fetch ulang untuk chart & kecamatan.
  final Map<String, List<SpptRowModel>> _rowsCache = {};

  // ── Paid SPPT rows ──────────────────────────────────────────────────────────

  @override
  Future<List<SpptRowModel>> getPaidSpptRows(int thnPajak) async {
    final cacheKey = 'paid_$thnPajak';
    if (_rowsCache.containsKey(cacheKey)) return _rowsCache[cacheKey]!;

    // Fetch semua halaman jika perlu; mulai dengan limit besar.
    const int limit = 100;
    int offset = 0;
    final List<SpptRowModel> allRows = [];

    while (true) {
      final response = await _dio.post<Map<String, dynamic>>(
        '/sppt/list',
        data: {
          'json': {
            'thnPajak': thnPajak,
            'kdPropinsi': _kdPropinsi,
            'statusPembayaran': '1',
            'limit': limit,
            'offset': offset,
          },
        },
      );

      final parsed = SpptListResponse.fromJson(response.data!);
      allRows.addAll(parsed.rows);

      // Stop jika sudah mengambil semua data
      if (parsed.rows.length < limit || allRows.length >= parsed.total) break;
      offset += limit;
    }

    _rowsCache[cacheKey] = allRows;
    return allRows;
  }

  // ── Unpaid WP count ─────────────────────────────────────────────────────────

  @override
  Future<int> getUnpaidWpCount(int thnPajak) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/sppt/list',
      data: {
        'json': {
          'thnPajak': thnPajak,
          'kdPropinsi': _kdPropinsi,
          'statusPembayaran': '0',
          'limit': 100,
          'offset': 0,
        },
      },
    );
    final parsed = SpptListResponse.fromJson(response.data!);
    return parsed.total;
  }

  // ── Kecamatan list ──────────────────────────────────────────────────────────

  @override
  Future<List<KecamatanEntity>> getKecamatanList({
    required String kdDati2,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/wilayah/listKecamatan',
      data: {
        'json': {'kdPropinsi': _kdPropinsi, 'kdDati2': kdDati2},
      },
    );
    final parsed = KecamatanListResponse.fromJson(response.data!);
    return parsed.rows;
  }

  // ── Kelurahan list ──────────────────────────────────────────────────────────

  @override
  Future<List<KelurahanEntity>> getKelurahanList({
    required String kdDati2,
    required String kdKecamatan,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/wilayah/listKelurahan',
      data: {
        'json': {
          'kdPropinsi': _kdPropinsi,
          'kdDati2': kdDati2,
          'kdKecamatan': kdKecamatan,
        },
      },
    );

    final List<dynamic> jsonList =
        response.data?['json'] as List<dynamic>? ?? [];
    return jsonList
        .map((e) => KelurahanModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
