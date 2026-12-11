import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_exception.dart';
import '../../../core/money/money.dart';

part 'dashboard_repository.g.dart';

@riverpod
DashboardRepository dashboardRepository(Ref ref) =>
    DashboardRepository(dio: ref.watch(dioProvider));

class DashboardRepository {
  DashboardRepository({required this.dio});
  final Dio dio;

  Future<DashboardSummary> load() async {
    try {
      final response = await dio.get<Map<String, dynamic>>('/dashboard');
      return DashboardSummary.fromJson(response.data!);
    } catch (error) {
      throw ApiException.from(error);
    }
  }
}

/// The money figures are null when the server hides them from this login: a
/// staff member the owner has not allowed to see balances. The counts are
/// always there. Decision 070.
class DashboardSummary {
  const DashboardSummary({
    required this.cashHeld,
    required this.monthIn,
    required this.monthOut,
    required this.monthNet,
    required this.pendingCount,
    required this.openFlagCount,
    required this.historyMerged,
    this.balancesHidden = false,
  });

  factory DashboardSummary.fromJson(Map<String, dynamic> json) => DashboardSummary(
        cashHeld: _money(json['cashHeld']),
        monthIn: _money(json['monthIn']),
        monthOut: _money(json['monthOut']),
        monthNet: _money(json['monthNet']),
        pendingCount: json['pendingCount'] as int? ?? 0,
        openFlagCount: json['openFlagCount'] as int? ?? 0,
        historyMerged: json['historyMerged'] as bool? ?? false,
        balancesHidden: json['balancesHidden'] as bool? ?? false,
      );

  static Money? _money(Object? value) =>
      value == null ? null : Money.fromJson(value as Map<String, dynamic>);

  final Money? cashHeld;
  final Money? monthIn;
  final Money? monthOut;
  final Money? monthNet;
  final int pendingCount;
  final int openFlagCount;
  final bool historyMerged;
  final bool balancesHidden;
}
