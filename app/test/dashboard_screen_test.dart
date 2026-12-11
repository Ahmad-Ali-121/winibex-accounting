// The home screen's money cards, and what a login without balances sees
// instead. Decision 070.

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:winibex_accounting/core/theme/app_theme.dart';
import 'package:winibex_accounting/features/dashboard/data/dashboard_repository.dart';
import 'package:winibex_accounting/features/dashboard/presentation/dashboard_screen.dart';
import 'package:winibex_accounting/l10n/generated/app_localizations.dart';

class _FakeDashboardRepository extends DashboardRepository {
  _FakeDashboardRepository(this.json) : super(dio: Dio());

  final Map<String, dynamic> json;

  @override
  Future<DashboardSummary> load() async => DashboardSummary.fromJson(json);
}

Map<String, dynamic> _pkr(int minor) => {'minor': minor, 'currency': 'PKR'};

Future<void> _pump(WidgetTester tester, Map<String, dynamic> json) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [dashboardRepositoryProvider.overrideWithValue(_FakeDashboardRepository(json))],
      child: MaterialApp(
        theme: AppTheme.light,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: DashboardScreen()),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

AppLocalizations _l10n(WidgetTester tester) =>
    AppLocalizations.of(tester.element(find.byType(DashboardScreen)));

void main() {
  testWidgets('the money cards show what the server sent', (tester) async {
    await _pump(tester, {
      'cashHeld': _pkr(50000000),
      'monthIn': _pkr(2000000),
      'monthOut': _pkr(500000),
      'monthNet': _pkr(1500000),
      'pendingCount': 0,
      'openFlagCount': 0,
      'historyMerged': true,
      'balancesHidden': false,
    });
    final l10n = _l10n(tester);

    expect(find.text(l10n.dashboardCashHeld), findsOneWidget);
    expect(find.text('PKR 500,000.00'), findsOneWidget);
    expect(find.text(l10n.dashboardBalancesHiddenTitle), findsNothing);
  });

  testWidgets('with balances hidden, one card says so and no figure is shown', (tester) async {
    await _pump(tester, {
      'cashHeld': null,
      'monthIn': null,
      'monthOut': null,
      'monthNet': null,
      'pendingCount': 2,
      'openFlagCount': 0,
      'historyMerged': false,
      'balancesHidden': true,
    });
    final l10n = _l10n(tester);

    expect(find.text(l10n.dashboardBalancesHiddenTitle), findsOneWidget);
    expect(find.text(l10n.dashboardCashHeld), findsNothing);
    expect(find.textContaining('PKR'), findsNothing);
    expect(find.text(l10n.dashboardWaitingApproval(2)), findsOneWidget, reason: 'the counts stay');
  });
}
