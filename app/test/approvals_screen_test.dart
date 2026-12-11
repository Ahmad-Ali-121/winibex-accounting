// The approval inbox.
//
// The rule it exists to enforce is decision 036: nobody approves their own
// entry under the same login. The inbox says so on the row rather than letting
// someone press approve and collect a 403.

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:winibex_accounting/core/api/api_exception.dart';
import 'package:winibex_accounting/core/money/money.dart';
import 'package:winibex_accounting/core/theme/app_theme.dart';
import 'package:winibex_accounting/features/transactions/data/transactions_repository.dart';
import 'package:winibex_accounting/features/transactions/domain/ledger.dart';
import 'package:winibex_accounting/features/transactions/presentation/approvals_screen.dart';
import 'package:winibex_accounting/l10n/generated/app_localizations.dart';

Approval _approval({
  int id = 1,
  String description = 'Office rent July',
  int amount = 900000,
  bool isOwnEntry = false,
  int flagCount = 0,
}) {
  return Approval(
    summary: TransactionSummary(
      id: id,
      date: '2026-07-05',
      direction: 'out',
      amount: Money.pkr(amount),
      description: description,
      status: 'pending',
      entryType: 'normal',
      flagCount: flagCount,
      isReversed: false,
      isReversal: false,
      accountName: 'Winibex bank',
      categoryName: 'Rent',
      createdByName: 'Maryam',
    ),
    createdBy: 3,
    isOwnEntry: isOwnEntry,
    submittedAt: '2026-07-05T09:00:00Z',
  );
}

class _FakeRepository extends TransactionsRepository {
  _FakeRepository({List<Approval>? waiting, this.approveFails, this.warnUnlessAcknowledged})
      : waiting = waiting ?? [_approval()],
        super(dio: Dio());

  final List<Approval> waiting;

  /// What the server says when it refuses, such as an admin over their limit.
  final ApiException? approveFails;

  /// A warning the server raises at approval until it is acknowledged, such
  /// as a bank going below zero since the entry was made. Decision 070.
  final ApiWarning? warnUnlessAcknowledged;

  /// What each approve call acknowledged, in order.
  final List<List<String>> acknowledgedCalls = [];

  int? approved;
  int? rejected;
  String? rejectReason;

  @override
  Future<List<Approval>> approvals() async => waiting;

  @override
  Future<void> approve(int id, String idempotencyKey, {List<String> acknowledged = const []}) async {
    acknowledgedCalls.add(acknowledged);
    final failure = approveFails;
    if (failure != null) throw failure;
    final warning = warnUnlessAcknowledged;
    if (warning != null && !acknowledged.contains(warning.code)) {
      throw ApiException(
        code: 'VALIDATION_WARNINGS',
        message: 'Check this before approving.',
        status: 409,
        details: {
          'warnings': [
            {'code': warning.code, 'message': warning.message},
          ],
        },
      );
    }
    approved = id;
  }

  @override
  Future<void> reject(int id, String reason) async {
    rejected = id;
    rejectReason = reason;
  }
}

Future<void> _pump(WidgetTester tester, _FakeRepository repository) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [transactionsRepositoryProvider.overrideWithValue(repository)],
      child: MaterialApp(
        theme: AppTheme.light,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: ApprovalsScreen()),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

/// The wording comes from app_en.arb and is Ahmad's to change. Reading it from
/// the tree keeps these tests about what the screen does rather than about the
/// exact words it uses.
AppLocalizations _l10n(WidgetTester tester) =>
    AppLocalizations.of(tester.element(find.byType(ApprovalsScreen)));

void main() {
  testWidgets('what is waiting is listed with who entered it', (tester) async {
    await _pump(tester, _FakeRepository());
    final l10n = _l10n(tester);

    expect(find.text('Office rent July'), findsOneWidget);
    expect(find.textContaining('Maryam'), findsOneWidget);
    expect(find.text('-9,000.00'), findsOneWidget);
    expect(find.text(l10n.actionApprove), findsOneWidget);
  });

  testWidgets('your own entry offers no buttons, and says why', (tester) async {
    await _pump(tester, _FakeRepository(waiting: [_approval(isOwnEntry: true)]));
    final l10n = _l10n(tester);

    expect(find.text(l10n.actionApprove), findsNothing);
    expect(find.text(l10n.actionReject), findsNothing);
    expect(find.text(l10n.approvalsYourOwn), findsOneWidget);
  });

  testWidgets('an entry with flags shows how many', (tester) async {
    await _pump(tester, _FakeRepository(waiting: [_approval(flagCount: 2)]));
    expect(find.text(_l10n(tester).approvalsHasFlags(2)), findsOneWidget);
  });

  testWidgets('approving posts it', (tester) async {
    final repository = _FakeRepository(waiting: [_approval(id: 7)]);
    await _pump(tester, repository);

    await tester.tap(find.text(_l10n(tester).actionApprove));
    await tester.pumpAndSettle();

    expect(repository.approved, 7);
  });

  testWidgets('rejecting asks for a reason and sends it', (tester) async {
    final repository = _FakeRepository(waiting: [_approval(id: 9)]);
    await _pump(tester, repository);
    final l10n = _l10n(tester);

    await tester.tap(find.text(l10n.actionReject));
    await tester.pumpAndSettle();

    expect(find.text(l10n.rejectTitle), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Wrong account, should be petty cash');
    await tester.tap(find.widgetWithText(FilledButton, l10n.actionReject));
    await tester.pumpAndSettle();

    expect(repository.rejected, 9);
    expect(repository.rejectReason, 'Wrong account, should be petty cash');
  });

  testWidgets('rejecting with no reason sends nothing', (tester) async {
    final repository = _FakeRepository(waiting: [_approval(id: 9)]);
    await _pump(tester, repository);
    final l10n = _l10n(tester);

    await tester.tap(find.text(l10n.actionReject));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, l10n.actionReject));
    await tester.pumpAndSettle();

    expect(
      repository.rejected,
      isNull,
      reason: 'a rejection with no reason tells the person nothing to fix',
    );
    expect(find.text(l10n.errNoteTooShort), findsOneWidget, reason: 'O5: say why, do not close');
    expect(find.text(l10n.rejectTitle), findsOneWidget, reason: 'the dialog stays open');
  });

  testWidgets('an empty inbox says so rather than showing an empty list', (tester) async {
    await _pump(tester, _FakeRepository(waiting: []));
    expect(find.text(_l10n(tester).emptyApprovalsTitle), findsOneWidget);
  });

  // Defect D3: the refusal used to leave the card where it was, with no word.
  testWidgets('a refused approval says why', (tester) async {
    const reason = 'That entry is above your approval limit.';
    final repository = _FakeRepository(
      waiting: [_approval(id: 7)],
      approveFails: const ApiException(code: 'APPROVAL_LIMIT_EXCEEDED', message: reason, status: 403),
    );
    await _pump(tester, repository);

    await tester.tap(find.text(_l10n(tester).actionApprove));
    await tester.pumpAndSettle();

    expect(find.text(reason), findsOneWidget);
    expect(repository.approved, isNull);
    expect(find.text('Office rent July'), findsOneWidget, reason: 'it is still waiting');
  });

  // Decision 070: the money is checked again at approval.
  testWidgets('a bank going below zero is asked about, and approved once confirmed', (tester) async {
    const message = 'Approving takes Winibex bank below zero. It holds PKR 2,000 now.';
    final repository = _FakeRepository(
      waiting: [_approval(id: 7)],
      warnUnlessAcknowledged: const ApiWarning(code: 'BANK_BELOW_ZERO', message: message),
    );
    await _pump(tester, repository);
    final l10n = _l10n(tester);

    await tester.tap(find.text(l10n.actionApprove));
    await tester.pumpAndSettle();

    expect(find.text(l10n.warnTitle), findsOneWidget);
    expect(find.text(message), findsOneWidget);
    expect(repository.approved, isNull, reason: 'nothing posts before the approver confirms');

    await tester.tap(find.text(l10n.actionSaveAnyway));
    await tester.pumpAndSettle();

    expect(repository.approved, 7);
    expect(repository.acknowledgedCalls.last, ['BANK_BELOW_ZERO']);
  });

  testWidgets('going back from the bank warning approves nothing', (tester) async {
    final repository = _FakeRepository(
      waiting: [_approval(id: 7)],
      warnUnlessAcknowledged: const ApiWarning(code: 'BANK_BELOW_ZERO', message: 'Below zero.'),
    );
    await _pump(tester, repository);
    final l10n = _l10n(tester);

    await tester.tap(find.text(l10n.actionApprove));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.actionGoBack));
    await tester.pumpAndSettle();

    expect(repository.approved, isNull);
    expect(repository.acknowledgedCalls.length, 1);
    expect(find.text('Office rent July'), findsOneWidget, reason: 'it is still waiting');
  });

  testWidgets('office cash that would go below zero is refused with what it holds', (tester) async {
    const reason = 'Office cash holds PKR 2,000 now, and this entry takes PKR 8,000. '
        'Top it up, or change the entry, before approving.';
    final repository = _FakeRepository(
      waiting: [_approval(id: 7)],
      approveFails: const ApiException(code: 'CASH_BELOW_ZERO', message: reason, status: 400),
    );
    await _pump(tester, repository);

    await tester.tap(find.text(_l10n(tester).actionApprove));
    await tester.pumpAndSettle();

    expect(find.text(reason), findsOneWidget);
    expect(find.text(_l10n(tester).warnTitle), findsNothing, reason: 'a block is not a warning');
    expect(repository.approved, isNull);
  });
}
