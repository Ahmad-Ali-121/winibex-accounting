// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Winibex Accounting';

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navTransactions => 'Transactions';

  @override
  String get navApprovals => 'Approvals';

  @override
  String get navClients => 'Clients';

  @override
  String get navInvoices => 'Invoices';

  @override
  String get navQuotations => 'Quotations';

  @override
  String get navPayroll => 'Payroll';

  @override
  String get navRecurring => 'Recurring costs';

  @override
  String get navReports => 'Reports';

  @override
  String get navSettings => 'Settings';

  @override
  String get actionSave => 'Save';

  @override
  String get actionSaveDraft => 'Save draft';

  @override
  String get actionSubmit => 'Submit for approval';

  @override
  String get actionApprove => 'Approve and post';

  @override
  String get actionReject => 'Reject';

  @override
  String get actionReverse => 'Reverse entry';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionBack => 'Back';

  @override
  String get actionNext => 'Next';

  @override
  String get actionEdit => 'Edit';

  @override
  String get actionSearch => 'Search';

  @override
  String get actionExportCsv => 'Export CSV';

  @override
  String get actionCopyRow => 'Copy row';

  @override
  String get actionDownloadPdf => 'Download PDF';

  @override
  String get actionAttachReceipt => 'Attach receipt';

  @override
  String get actionTakePhoto => 'Take photo';

  @override
  String get actionViewJournal => 'View journal entry';

  @override
  String get actionAddTaxLine => 'Add tax line';

  @override
  String get actionAddCharge => 'Add charge';

  @override
  String get actionNewTransaction => 'New transaction';

  @override
  String get actionNewInvoice => 'New invoice';

  @override
  String get actionNewQuotation => 'New quotation';

  @override
  String get actionConvertToInvoice => 'Convert to invoice';

  @override
  String get actionSignIn => 'Sign in';

  @override
  String get actionSignOut => 'Sign out';

  @override
  String get actionProceedAnyway => 'Proceed anyway';

  @override
  String get actionReviewMatch => 'Review matching entry';

  @override
  String get fieldDate => 'Date';

  @override
  String get fieldDirection => 'Direction';

  @override
  String get fieldCurrency => 'Currency';

  @override
  String get fieldAmount => 'Amount';

  @override
  String get fieldPaidBy => 'Paid by';

  @override
  String get fieldReceivedInto => 'Received into';

  @override
  String get fieldExchangeRate => 'Exchange rate';

  @override
  String get fieldPkrAmount => 'PKR amount';

  @override
  String get fieldCategory => 'Category';

  @override
  String get fieldAccount => 'Account';

  @override
  String get fieldDescription => 'Description';

  @override
  String get fieldClient => 'Client';

  @override
  String get fieldProject => 'Project';

  @override
  String get fieldRebillable => 'Client will pay this back';

  @override
  String get fieldReference => 'Reference';

  @override
  String get fieldReceipt => 'Receipt';

  @override
  String get fieldReason => 'Reason';

  @override
  String get fieldEmail => 'Email';

  @override
  String get fieldPassword => 'Password';

  @override
  String get directionMoneyIn => 'Money in';

  @override
  String get directionMoneyOut => 'Money out';

  @override
  String get directionTransfer => 'Transfer';

  @override
  String get paidByCompany => 'Company account';

  @override
  String paidByPerson(String name) {
    return '$name, personally';
  }

  @override
  String get statusDraft => 'Draft';

  @override
  String get statusPending => 'Pending approval';

  @override
  String get statusPosted => 'Posted';

  @override
  String get statusRejected => 'Rejected';

  @override
  String get statusReversed => 'Reversed';

  @override
  String get statusPaid => 'Paid';

  @override
  String get statusPartial => 'Partially paid';

  @override
  String get statusOverdue => 'Overdue';

  @override
  String get statusSent => 'Sent';

  @override
  String get statusAccepted => 'Accepted';

  @override
  String get statusConverted => 'Converted';

  @override
  String get clientStatusActive => 'Active';

  @override
  String get clientStatusOnCall => 'On call';

  @override
  String get clientStatusPaused => 'Paused';

  @override
  String get clientStatusClosed => 'Closed';

  @override
  String get colDate => 'Date';

  @override
  String get colNumber => 'No.';

  @override
  String get colDescription => 'Description';

  @override
  String get colAccount => 'Account';

  @override
  String get colCategory => 'Category';

  @override
  String get colDebit => 'Debit';

  @override
  String get colCredit => 'Credit';

  @override
  String get colBalance => 'Balance';

  @override
  String get colStatus => 'Status';

  @override
  String get colClient => 'Client';

  @override
  String get colEnteredBy => 'Entered by';

  @override
  String get stepDirection => 'What kind of entry is this?';

  @override
  String get stepCurrency => 'Which currency?';

  @override
  String get stepAmount => 'How much?';

  @override
  String get stepPaidBy => 'Who paid?';

  @override
  String get stepReceivedInto => 'Where did the money land?';

  @override
  String get stepConversion => 'Conversion to PKR';

  @override
  String get stepTaxes => 'Taxes and charges';

  @override
  String get stepDetails => 'What was it for?';

  @override
  String get stepReceipt => 'Receipt';

  @override
  String get stepReview => 'Review before submitting';

  @override
  String hintLastRate(String currency, String rate) {
    return 'Last rate used for $currency: $rate';
  }

  @override
  String get hintEnterRateOrPkr =>
      'Enter the rate or the PKR amount. The other fills in.';

  @override
  String hintPersonPayable(String name) {
    return 'The company will owe $name this amount until it is reimbursed.';
  }

  @override
  String get hintReceiptRequired => 'A receipt is required for this entry.';

  @override
  String get hintReceiptOptional =>
      'Optional. Entries without a receipt are flagged for review.';

  @override
  String get totalPkrOut => 'Total PKR out';

  @override
  String get totalPkrIn => 'Total PKR received';

  @override
  String rowsAndTotal(int count, String total) {
    return '$count entries, $total';
  }

  @override
  String confirmPosted(String account, String balance) {
    return 'Posted. $account is now $balance.';
  }

  @override
  String confirmSubmitted(String approver) {
    return 'Submitted. Waiting for $approver to approve.';
  }

  @override
  String get confirmDraftSaved => 'Draft saved.';

  @override
  String get confirmReversed =>
      'Reversed. Both entries stay in the ledger, linked.';

  @override
  String confirmRejected(String name) {
    return 'Rejected. $name can see the reason.';
  }

  @override
  String get errUnbalanced => 'Debits and credits do not match.';

  @override
  String get errMissingCategory => 'Pick a category before submitting.';

  @override
  String get errMissingAccount => 'Pick an account before submitting.';

  @override
  String get errAmountNotPositive =>
      'Enter an amount above zero. Direction sets whether money comes in or goes out.';

  @override
  String get errFutureDate => 'The date cannot be in the future.';

  @override
  String get errBeforeOpening =>
      'This date is before the account\'s opening date.';

  @override
  String get errNeedRateOrPkr => 'Enter the exchange rate or the PKR amount.';

  @override
  String get errRateNotPositive => 'The exchange rate must be above zero.';

  @override
  String get errTaxExceedsBase =>
      'A tax line cannot be larger than the amount it is calculated on.';

  @override
  String get errTaxNotInEffect =>
      'This tax was not in effect on the transaction date.';

  @override
  String errCashNegative(String account, String balance) {
    return '$account only has $balance. Cash cannot go below zero.';
  }

  @override
  String get errSameAccountTransfer =>
      'Choose two different accounts for a transfer.';

  @override
  String errOverpayment(String remaining) {
    return 'This is more than the invoice\'s remaining $remaining. Record the extra as a customer advance.';
  }

  @override
  String get errReceiptRequired =>
      'Attach a receipt. It is required for this kind of entry.';

  @override
  String get errPostedImmutable =>
      'Posted entries cannot be edited. Reverse it and enter a corrected one.';

  @override
  String errDuplicateReference(String account) {
    return 'This reference is already used on $account.';
  }

  @override
  String get errNetwork =>
      'Could not reach the server. Check the connection and try again.';

  @override
  String get errSignIn => 'Email or password is incorrect.';

  @override
  String warnPossibleDuplicate(String account, String date) {
    return 'An entry for the same amount on $account was recorded on $date.';
  }

  @override
  String warnUnusualAmount(String category) {
    return 'This is more than three times the usual amount for $category.';
  }

  @override
  String warnRateDeviation(String percent, String currency) {
    return 'This rate is $percent% away from the last rate used for $currency.';
  }

  @override
  String get warnBackdated => 'This date is more than 90 days ago.';

  @override
  String warnClosedClient(String client) {
    return '$client is marked closed.';
  }

  @override
  String get warnTaxOverride =>
      'This tax rate differs from the configured rate.';

  @override
  String get warnLargeCash =>
      'Large cash expense. Double check before submitting.';

  @override
  String get flagNoReceipt => 'No receipt';

  @override
  String get flagThinDescription => 'Description too short';

  @override
  String get flagSelfApproved => 'Created and approved by the same person';

  @override
  String get flagPassThroughAging =>
      'Money held in a pass-through account over 14 days';

  @override
  String get flagUninvoicedRebillable =>
      'Spent for a client 30 days ago and not yet billed to them';

  @override
  String get emptyTransactions =>
      'No transactions yet. Record the first money in or money out to start the ledger.';

  @override
  String get emptyApprovals => 'Nothing waiting for approval.';

  @override
  String get emptyClients =>
      'No clients yet. Add one to link income and spending to it.';

  @override
  String get emptyInvoices =>
      'No invoices yet. Create one, or convert an accepted quotation.';

  @override
  String get emptyFlags => 'No flagged entries. Everything has been reviewed.';

  @override
  String emptySearch(String query) {
    return 'No entries match \"$query\".';
  }

  @override
  String get termDebit => 'Debit';

  @override
  String get termDebitTip =>
      'The left side of a journal entry. Increases assets and expenses, decreases liabilities and income.';

  @override
  String get termCredit => 'Credit';

  @override
  String get termCreditTip =>
      'The right side of a journal entry. Increases liabilities and income, decreases assets and expenses.';

  @override
  String get termJournalEntry => 'Journal entry';

  @override
  String get termJournalEntryTip =>
      'The debit and credit lines this transaction records in the books. Debits always equal credits.';

  @override
  String get termPosted => 'Posted';

  @override
  String get termPostedTip =>
      'Recorded in the books. A posted entry cannot be edited, only reversed.';

  @override
  String get termDraft => 'Draft';

  @override
  String get termDraftTip =>
      'Saved but not submitted. Does not affect any balance.';

  @override
  String get termReversal => 'Reversal';

  @override
  String get termReversalTip =>
      'An equal and opposite entry that cancels a posted one. Both stay visible so the history is complete.';

  @override
  String get termAccountsReceivable => 'Accounts receivable';

  @override
  String get termAccountsReceivableTip =>
      'Money clients owe Winibex for invoices not yet paid.';

  @override
  String get termAccountsPayable => 'Accounts payable';

  @override
  String get termAccountsPayableTip =>
      'Money Winibex owes to suppliers, contractors or people who paid on its behalf.';

  @override
  String get termRebillable => 'Client will pay back';

  @override
  String get termRebillableTip =>
      'Spent for a client who will repay it. It is not counted as our cost. It waits as money the client owes until they pay.';

  @override
  String get termAbsorbed => 'Absorbed';

  @override
  String get termAbsorbedTip =>
      'Spent on a client\'s behalf and not charged back. Comes out of the profit on that client.';

  @override
  String get termPassThrough => 'Pass-through account';

  @override
  String get termPassThroughTip =>
      'A personal account where company money lands before being transferred to Winibex. Only company money is tracked here.';

  @override
  String get termTrialBalance => 'Trial balance';

  @override
  String get termTrialBalanceTip =>
      'Every account\'s debit or credit total. The two columns must be equal, which proves the books are internally consistent.';

  @override
  String get termChartOfAccounts => 'Chart of accounts';

  @override
  String get termChartOfAccountsTip =>
      'The full list of accounts the books are organised into, from cash and bank to income and expenses.';

  @override
  String get termExchangeRate => 'Exchange rate';

  @override
  String get termExchangeRateTip =>
      'PKR per one unit of the foreign currency. Use the rate the bank actually applied.';

  @override
  String get termWithholdingTax => 'Withholding tax';

  @override
  String get termWithholdingTaxTip =>
      'Tax deducted at source by the payer and deposited with FBR on the recipient\'s behalf.';

  @override
  String get termFinalTax154A => 'Final tax, Section 154A';

  @override
  String get termFinalTax154ATip =>
      'Tax the bank deducts on IT export receipts for PSEB-registered companies. It is the full tax on that income.';

  @override
  String get termRunway => 'Runway';

  @override
  String get termRunwayTip =>
      'How many months current cash covers fixed costs such as salaries and subscriptions, assuming no new income.';

  @override
  String get termFiscalYear => 'Fiscal year';

  @override
  String get termFiscalYearTip =>
      '1 July to 30 June, matching the Pakistan tax year.';

  @override
  String get termPartnerShare => 'Partner share';

  @override
  String get termPartnerShareTip =>
      'The portion of earnings kept by the owner of an Upwork or other platform account used for the work.';

  @override
  String get loginHeading => 'Sign in';

  @override
  String get loginSubheading => 'Winibex internal books';

  @override
  String get loginEmailRequired => 'Enter your email address.';

  @override
  String get loginPasswordRequired => 'Enter your password.';

  @override
  String get loginSigningIn => 'Signing in...';

  @override
  String get errTooManyAttempts =>
      'Too many sign-in attempts. Try again in a few minutes.';

  @override
  String get errServer => 'Something went wrong. Try again.';

  @override
  String get errSessionExpired => 'Your session has expired. Sign in again.';

  @override
  String get mustChangePassword => 'Set a new password before continuing.';

  @override
  String get actionRetry => 'Try again';

  @override
  String get themeSystem => 'Match system';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get a11yToggleTheme => 'Change theme';

  @override
  String a11yWhatIsTerm(String term) {
    return 'What does $term mean?';
  }

  @override
  String get errAccountInactive =>
      'This account has been deactivated. Ask the owner.';

  @override
  String get navAccounts => 'Accounts';

  @override
  String get accountsTitle => 'Accounts';

  @override
  String get accountsSubtitle => 'What the company holds today';

  @override
  String get accountsColumnAccount => 'ACCOUNT';

  @override
  String get accountsColumnLedger => 'LEDGER';

  @override
  String get accountsColumnBalance => 'BALANCE';

  @override
  String get accountsTotal => 'Total held';

  @override
  String get accountsInactive => 'Closed';

  @override
  String get accountsHistoryNotMerged =>
      'These balances start from 1 July 2026. Entries before that are excluded until history has been checked against the opening entry.';

  @override
  String get accountTypeBank => 'Bank';

  @override
  String get accountTypeCash => 'Cash';

  @override
  String get accountTypePettyCash => 'Petty cash';

  @override
  String get accountTypeCheque => 'Cheques';

  @override
  String get accountTypePassThrough => 'Pass-through';

  @override
  String get emptyAccountsTitle => 'No accounts yet';

  @override
  String get emptyAccountsDetail => 'Accounts are set up once, in Settings.';

  @override
  String get navNewEntry => 'New entry';

  @override
  String stepCounter(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get stepDirectionQuestion => 'Did money come in, or go out?';

  @override
  String get stepDateQuestion => 'When did it move?';

  @override
  String get stepAmountQuestion => 'How much?';

  @override
  String get stepPaidFromQuestion => 'Which account did it leave?';

  @override
  String get stepReceivedIntoQuestion => 'Which account did it arrive in?';

  @override
  String get stepPaidByPerson => 'Or someone paid it personally';

  @override
  String get stepCategoryQuestion => 'What was it for?';

  @override
  String get stepReviewQuestion => 'Check this before saving';

  @override
  String get currencyPkr => 'Rupees';

  @override
  String get currencyForeign => 'Foreign currency';

  @override
  String get fieldForeignAmount => 'Amount in the original currency';

  @override
  String get fieldRate => 'Exchange rate';

  @override
  String get fieldPkrReceived => 'Rupees actually received';

  @override
  String get fieldHoldsNow => 'Holds';

  @override
  String get hintDateIsPaymentDate =>
      'The date the money moved, not the date you are entering it.';

  @override
  String get hintAmountIsGross =>
      'Before any tax or bank charges. Those are added after the category.';

  @override
  String get hintRateOrPkr =>
      'Enter the rate, or leave it and type the rupees the bank gave.';

  @override
  String get hintDescription => 'Enough that you will recognise it in a year.';

  @override
  String get hintRebillable =>
      'Spent for a client who will repay it. It is not counted as our cost. It waits as money the client owes until they pay.';

  @override
  String get hintPaidByPerson =>
      'No company account moves. The company owes them instead.';

  @override
  String get previewNotReady =>
      'Fill in the amount, the account and the category to see the journal entry.';

  @override
  String get journalColumnAccount => 'ACCOUNT';

  @override
  String get journalBalanced => 'Balanced';

  @override
  String get actionSaveAndPost => 'Save and post';

  @override
  String get actionSubmitForApproval => 'Submit for approval';

  @override
  String get actionGoBack => 'Go back and check';

  @override
  String get actionSaveAnyway => 'Save anyway';

  @override
  String get warnTitle => 'Check these first';

  @override
  String get warnIntro =>
      'Nothing is wrong with the entry. These are worth a look before it goes in.';

  @override
  String get entrySavedPosted => 'Saved and posted.';

  @override
  String get entrySavedPending => 'Submitted. Someone else will approve it.';

  @override
  String get hintSearchLedger =>
      'Search descriptions, journal numbers and references';

  @override
  String ledgerShowing(int shown, int total) {
    return 'Showing $shown of $total';
  }

  @override
  String get ledgerFlagged => 'This entry has something to review';

  @override
  String get ledgerReversedNotice =>
      'This entry was reversed. Both it and its reversal stay in the book.';

  @override
  String get emptyLedgerTitle => 'Nothing here yet';

  @override
  String get emptyLedgerDetail =>
      'Entries appear here as soon as they are submitted.';

  @override
  String get emptyApprovalsTitle => 'Nothing waiting';

  @override
  String get emptyApprovalsDetail =>
      'Entries submitted for approval show up here.';

  @override
  String get approvalsYourOwn =>
      'You entered this, so someone else has to approve it.';

  @override
  String approvalsHasFlags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count things to review',
      one: '1 thing to review',
    );
    return '$_temp0';
  }

  @override
  String get rejectTitle => 'Send it back';

  @override
  String get hintRejectReason =>
      'They will see this, so say what needs changing.';

  @override
  String get actionPrevious => 'Previous';

  @override
  String get actionNextPage => 'Next page';

  @override
  String get actionClose => 'Close';

  @override
  String get stepReceiptQuestion => 'Attach the receipt';

  @override
  String get hintReceipt =>
      'A photo or a PDF. A payment over the limit in Settings cannot be posted without one, and you can also add it later.';

  @override
  String get actionRemove => 'Remove';

  @override
  String receiptSize(int kb) {
    return '$kb KB';
  }

  @override
  String get navFlags => 'To review';

  @override
  String get dashboardTitle => 'Overview';

  @override
  String get dashboardCashHeld => 'Cash the company holds';

  @override
  String get dashboardBeforeHistory =>
      'From 1 July 2026 onward. Earlier entries are excluded until history is checked.';

  @override
  String get dashboardInThisMonth => 'In this month';

  @override
  String get dashboardOutThisMonth => 'Out this month';

  @override
  String dashboardWaitingApproval(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entries waiting for approval',
      one: '1 entry waiting for approval',
    );
    return '$_temp0';
  }

  @override
  String dashboardOpenFlags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entries to review',
      one: '1 entry to review',
    );
    return '$_temp0';
  }

  @override
  String get emptyFlagsTitle => 'Nothing to review';

  @override
  String get emptyFlagsDetail =>
      'Warnings people confirmed, and flags like a missing receipt, show up here.';

  @override
  String flagsConfirmedBy(String name) {
    return 'confirmed by $name';
  }

  @override
  String get flagPossibleDuplicate => 'Possible duplicate';

  @override
  String get flagUnusualAmount => 'Unusual amount';

  @override
  String get flagBackdated => 'Backdated';

  @override
  String get flagBankBelowZero => 'Bank went below zero';

  @override
  String get flagLargeCash => 'Large cash payment';

  @override
  String get flagRateDeviation => 'Rate differs from last time';

  @override
  String get flagRepeatedDescription => 'Same as a recent entry';

  @override
  String get changePasswordHeading => 'Change your password';

  @override
  String get changePasswordForcedHeading => 'Set a new password';

  @override
  String get changePasswordSubheading =>
      'Enter your current password and choose a new one.';

  @override
  String get changePasswordForcedSubheading =>
      'This account still uses its first password. Choose a new one to continue.';

  @override
  String get changePasswordRule => 'At least 10 characters.';

  @override
  String get fieldCurrentPassword => 'Current password';

  @override
  String get fieldNewPassword => 'New password';

  @override
  String get fieldConfirmPassword => 'Confirm new password';

  @override
  String get changePasswordCurrentRequired => 'Enter your current password.';

  @override
  String get changePasswordTooShort => 'Use at least 10 characters.';

  @override
  String get changePasswordMismatch => 'The two passwords do not match.';

  @override
  String get changePasswordSaving => 'Saving';

  @override
  String get changePasswordDone => 'Password changed.';

  @override
  String get actionSetPassword => 'Set password';

  @override
  String get actionViewHistory => 'View history';

  @override
  String get historyTitle => 'Edit history';

  @override
  String get historyEmpty => 'Nothing has changed on this entry.';

  @override
  String get historyCreated => 'Created';

  @override
  String get historyUpdated => 'Edited';

  @override
  String get historyStatusChanged => 'Status changed';

  @override
  String get actionMarkReviewed => 'Mark reviewed';

  @override
  String get markReviewedTitle => 'Mark as reviewed';

  @override
  String get fieldReviewNote => 'Why it needs nothing more';

  @override
  String get hintReviewNote =>
      'Kept with the flag, so anyone can see why it was cleared.';

  @override
  String get flagMarkedReviewed => 'Marked as reviewed.';

  @override
  String get errNetworkEntryKept =>
      'Could not reach the server. Your entry is kept. Try again when connected.';

  @override
  String get errUnreadable =>
      'The app could not read the server\'s answer. Try again. If it keeps happening, tell whoever looks after the app.';

  @override
  String get errNoteTooShort => 'Write at least 3 characters.';

  @override
  String get actionPickDate => 'Pick a date';

  @override
  String get hintDateFormat => 'YYYY-MM-DD';

  @override
  String get hintCategorySearch =>
      'Type a name or a code, such as welfare or 6110';

  @override
  String get peopleTitle => 'People';

  @override
  String get peopleOwnerOnly =>
      'Only the owner can add people or change what they can do.';

  @override
  String get actionAddPerson => 'Add person';

  @override
  String get actionResetPassword => 'Reset password';

  @override
  String get actionSwitchOff => 'Switch off';

  @override
  String get actionSwitchOn => 'Switch on';

  @override
  String get roleOwner => 'Owner';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleStaff => 'Staff';

  @override
  String get roleHelpTitle => 'What each role can do';

  @override
  String get roleAdminHelp =>
      'Approves other people\'s entries, moves money between accounts, reverses entries, pays people back, adds vendors, issues cheques and clears flags. Cannot add people or change settings.';

  @override
  String get roleStaffHelp =>
      'Records money in and money out and sends it for approval. Never approves anyone else\'s entries. The owner can let them see balances or post their own entries, below.';

  @override
  String get officeLoginHelp =>
      'Turn this on for anyone who also knows the office login password. When the office login approves an entry this person made, the app keeps a quiet note, because it may be the same person approving their own work.';

  @override
  String get fieldFullName => 'Full name';

  @override
  String get fieldRole => 'Role';

  @override
  String get fieldApprovalLimit => 'Approval limit (PKR)';

  @override
  String get hintApprovalLimit =>
      'The biggest entry this person may approve. Leave empty for no limit. Bigger entries wait for the owner.';

  @override
  String get fieldPostsOwn => 'Can post their own entries';

  @override
  String get hintPostsOwn =>
      'On: their own entries go straight into the books. Off: someone else must approve them.';

  @override
  String get fieldSharesOfficeLogin => 'Also uses the office login';

  @override
  String get hintSharesOfficeLogin =>
      'Turn on if this person knows the office login password. Their entries approved by the office login get a quiet note.';

  @override
  String get fieldTemporaryPassword => 'Temporary password';

  @override
  String get hintTemporaryPassword =>
      'At least 10 characters. Give it to them in person. They must choose their own password the first time they sign in.';

  @override
  String get peopleApprovesUpTo => 'Approves up to';

  @override
  String get peopleNoLimit => 'Approves any amount';

  @override
  String get peoplePostsOwn => 'Posts own entries';

  @override
  String get peopleSharesLogin => 'Also uses the office login';

  @override
  String get peopleSwitchedOff => 'Switched off, cannot sign in';

  @override
  String get peopleMustChange => 'Has not set their own password yet';

  @override
  String personAdded(String name) {
    return '$name is added. Give them the temporary password in person.';
  }

  @override
  String get personSaved => 'Saved.';

  @override
  String get passwordReset =>
      'Password reset. They are signed out everywhere and must set a new one.';

  @override
  String get addPersonTitle => 'Add a person';

  @override
  String get editPersonTitle => 'Change what this person can do';

  @override
  String get errNameRequired => 'Enter their name.';

  @override
  String get errEmailInvalid => 'Enter a valid email address.';

  @override
  String resetPasswordTitle(String name) {
    return 'Reset password for $name';
  }

  @override
  String get peopleIntro =>
      'Who can sign in, and what each person may do. Only the owner can change this.';

  @override
  String get roleOwnerShort =>
      'Full access. Adds people and changes what they can do. The office login.';

  @override
  String get roleAdminShort =>
      'Approves entries and moves money. Cannot add people.';

  @override
  String get roleStaffShort =>
      'Records money in and out. Someone else approves it.';

  @override
  String get roleGuideSubtitle => 'Read this before giving someone a login.';

  @override
  String get roleGuideShowTable => 'See exactly who can do what';

  @override
  String get roleGuideTask => 'Task';

  @override
  String get capRecord => 'Record money in and money out';

  @override
  String get capPostOwn => 'Own entries go straight into the books';

  @override
  String get capApprove => 'Approve other people\'s entries';

  @override
  String get capMoveMoney => 'Move money between accounts';

  @override
  String get capReverse => 'Reverse a posted entry';

  @override
  String get capPayBack => 'Pay people back';

  @override
  String get capVendorsCheques => 'Add vendors and issue cheques';

  @override
  String get capClearFlags => 'Mark flags as reviewed';

  @override
  String get capPeople => 'Add people and change what they can do';

  @override
  String get capLimited => 'Depends on settings';

  @override
  String get capLimitedTip =>
      'Depends on this person\'s settings, which the owner sets: an approval limit, whether their own entries post straight away, and for staff, whether they see company balances.';

  @override
  String get a11yYes => 'Yes';

  @override
  String get a11yNo => 'No';

  @override
  String get peopleNobodyDeleted =>
      'Nobody is deleted. Someone who leaves is switched off, so every entry keeps the name of who made it.';

  @override
  String get peopleFullAccess => 'Full access';

  @override
  String get peopleOwnNeedApproval => 'Own entries need approval';

  @override
  String get peopleNeedsApproval => 'Every entry needs approval';

  @override
  String get peopleOwnerNote =>
      'This is the office login. It always has full access and changes its own password.';

  @override
  String get actionMore => 'More actions';

  @override
  String get peopleSectionOffice => 'Office login';

  @override
  String get peopleSectionAdmins => 'Admins';

  @override
  String get peopleSectionStaff => 'Staff members';

  @override
  String get peopleSectionOff => 'Switched off';

  @override
  String get dialogSectionWho => 'Who';

  @override
  String get dialogSectionApprovals => 'Approvals';

  @override
  String get dialogSectionSignIn => 'Sign-in';

  @override
  String get hintEmailIsLogin => 'They sign in with this email.';

  @override
  String get hintEmailFixed => 'The email they sign in with cannot be changed.';

  @override
  String get currencyCodePkr => 'PKR';

  @override
  String get hintNoLimit => 'No limit';

  @override
  String get actionGeneratePassword => 'Make one for me';

  @override
  String get actionCopy => 'Copy';

  @override
  String get passwordCopied => 'Password copied. Give it to them in person.';

  @override
  String get a11yShowPassword => 'Show password';

  @override
  String get a11yHidePassword => 'Hide password';

  @override
  String get resetPasswordBody =>
      'They will be signed out everywhere. Give them this temporary password; they choose their own the next time they sign in.';

  @override
  String switchOffTitle(String name) {
    return 'Switch off $name?';
  }

  @override
  String get switchOffBody =>
      'They are signed out at once and cannot sign in. Their entries stay in the books with their name. You can switch them back on at any time.';

  @override
  String personSwitchedOff(String name) {
    return '$name is switched off.';
  }

  @override
  String personSwitchedOn(String name) {
    return '$name can sign in again.';
  }

  @override
  String get stepTaxesQuestion => 'Any tax or charges on this?';

  @override
  String get hintTaxesStep =>
      'Suggested from the amount, the account and the category. Change a figure to what was actually taken, remove a line, or add one.';

  @override
  String get sectionTaxes => 'Taxes';

  @override
  String get sectionCharges => 'Charges';

  @override
  String get sectionPayee => 'Who is being paid';

  @override
  String get taxesNoneSuggested =>
      'Nothing suggested for this kind of entry. Add a tax if one was taken.';

  @override
  String get taxKeptBack => 'Kept back from the payee. We owe it to FBR.';

  @override
  String get taxTakenFromUs => 'Taken from us by the bank or the client.';

  @override
  String taxRateLine(String rate, String status) {
    return '$rate% at the $status rate, on';
  }

  @override
  String get taxStatusFiler => 'filer';

  @override
  String get taxStatusNonFiler => 'non-filer';

  @override
  String get taxChanged => 'Changed from the suggested figure';

  @override
  String get fieldTaxAmount => 'Amount taken';

  @override
  String get addTaxTitle => 'Add a tax';

  @override
  String get addTaxNone =>
      'No other tax is in force for this date and this kind of entry.';

  @override
  String get fieldPayee => 'Payee';

  @override
  String get hintPayee =>
      'The tax kept back is reported under their NTN or CNIC, and their filer status sets the rate.';

  @override
  String get payeeNoTaxId =>
      'No NTN or CNIC on record for them. Tax cannot be kept back until one is added.';

  @override
  String get payeeNoTaxIdShort => 'no NTN or CNIC';

  @override
  String get payeeNoneYet =>
      'No payees added yet. Tax kept back needs one. Payees are added on the Vendors screen.';

  @override
  String get chargeTypeBank => 'Bank charge';

  @override
  String get chargeTypeForex => 'Forex fee';

  @override
  String get chargeTypeCard => 'Card fee';

  @override
  String get chargeTypePlatform => 'Platform fee';

  @override
  String get chargeTypeOther => 'Other charge';

  @override
  String get fieldChargeType => 'Charge';

  @override
  String get fieldChargeAmount => 'Amount';

  @override
  String get fieldChargeAccount => 'Ledger account';

  @override
  String get hintChargeAccount =>
      'Leave it on the usual account unless the accountant says otherwise.';

  @override
  String get totalLeaves => 'Leaves the account';

  @override
  String get totalArrives => 'Reaches the account';

  @override
  String hintRateFor(String currency) {
    return 'Rupees for 1 $currency. The rupees below must equal the amount times the rate, within one rupee.';
  }

  @override
  String get fieldPkrPaid => 'Rupees actually paid';

  @override
  String chargeGoesTo(String account) {
    return 'Goes to $account';
  }

  @override
  String get actionUseAnotherAccount => 'Use another account';

  @override
  String actionBackToUsualAccount(String account) {
    return 'Back to $account';
  }

  @override
  String get actionMoveMoney => 'Move money';

  @override
  String get moveMoneyTitle => 'Move money between accounts';

  @override
  String get moveMoneyHint =>
      'For money that stays in the company: cash drawn from the bank, petty cash topped up. Both sides are recorded together.';

  @override
  String get fieldMoveFrom => 'From';

  @override
  String get fieldMoveTo => 'To';

  @override
  String get moveMoneySameAccount => 'Choose two different accounts.';

  @override
  String get fieldTransferFee => 'Bank fee, if any';

  @override
  String get hintTransferFee =>
      'Only if the bank took a fee for the transfer. It is recorded as a bank charge.';

  @override
  String get fieldDescriptionOptional => 'Note (optional)';

  @override
  String moveMoneyDone(String numbers) {
    return 'Moved. Recorded as $numbers.';
  }

  @override
  String get actionPaySomeoneBack => 'Pay someone back';

  @override
  String get actionPayBack => 'Pay back';

  @override
  String get payBackTitle => 'Pay someone back';

  @override
  String get payBackHint =>
      'For someone who paid company costs with their own money. Tick the costs being paid back now.';

  @override
  String get fieldPayBackPerson => 'Who';

  @override
  String get payBackCostsTitle => 'Costs they paid';

  @override
  String get payBackNothingOwed => 'Nothing is owed to them.';

  @override
  String get fieldPayingBack => 'Paying back';

  @override
  String get hintPayingBack => 'The full amount, unless only part is paid now.';

  @override
  String get fieldPaidFrom => 'Paid from';

  @override
  String payBackDone(String number, String owed) {
    return 'Paid back. Recorded as $number. Still owed to them: $owed.';
  }

  @override
  String get actionOpeningBalances => 'Opening balances';

  @override
  String pettyLowLead(String account) {
    return '$account holds';
  }

  @override
  String get pettyLowFloat => ', below its float of';

  @override
  String get pettyLowSuggest => '. Top up by';

  @override
  String get actionTopUp => 'Top up';

  @override
  String get owedTitle => 'Owed to people';

  @override
  String get owedHint =>
      'Company costs people paid with their own money, not yet paid back.';

  @override
  String get owedNobody => 'Nobody is owed money.';

  @override
  String get reverseTitle => 'Reverse this entry';

  @override
  String get fieldReverseReason => 'Why';

  @override
  String get hintReverseReason =>
      'Say what was wrong, such as \"Entered twice\" or \"Wrong account\". It shows in the ledger beside the reversal.';

  @override
  String reverseDone(String number) {
    return 'Reversed. The correction is $number.';
  }

  @override
  String get openingTitle => 'Opening balances';

  @override
  String openingSubtitle(String date) {
    return 'What the company had and owed at the end of $date, the day before the books started.';
  }

  @override
  String get openingOwnerOnly => 'Only the owner posts the opening balances.';

  @override
  String openingPosted(String number, String date) {
    return 'Posted as $number on $date. It cannot be changed. A wrong balance is corrected with a journal entry.';
  }

  @override
  String openingMerged(String number) {
    return 'Posted as $number, and reversed when history was merged.';
  }

  @override
  String get openingHowTo =>
      'Type each balance as a plain figure, the way the bank statement or the record shows it. Leave an account empty if it held nothing. If an account was overdrawn, ask the accountant before posting.';

  @override
  String get openingAssets => 'What the company had';

  @override
  String get openingAssetsHint =>
      'Bank and cash, money clients owed, advance tax paid.';

  @override
  String get openingLiabilities => 'What the company owed';

  @override
  String get openingLiabilitiesHint =>
      'Loans, unpaid bills, tax kept back and not yet paid to FBR, money owed to people.';

  @override
  String get openingEquity => 'Owners\' money';

  @override
  String get openingEquityHint =>
      'Share capital. The rest is worked out for you.';

  @override
  String get fieldBalance => 'Balance';

  @override
  String get actionReviewOpening => 'Review and post';

  @override
  String get openingReviewTitle => 'Post these opening balances?';

  @override
  String get openingReviewNote =>
      'Whatever is left over goes to 3400 Opening balance equity, worked out by the server. Once posted, this cannot be changed.';

  @override
  String get actionPostOpening => 'Post opening balances';

  @override
  String openingDone(String number) {
    return 'Opening balances posted as $number.';
  }

  @override
  String get navVendors => 'Vendors';

  @override
  String get navCheques => 'Cheques';

  @override
  String get vendorsTitle => 'Vendors';

  @override
  String get vendorsIntro =>
      'Everyone the company pays who is not staff: contractors, suppliers, platforms.';

  @override
  String get actionAddVendor => 'Add vendor';

  @override
  String get vendorsFilerHelp =>
      'Tax kept back from a vendor needs their NTN or CNIC, and the rate depends on whether they are a filer, that is on FBR\'s Active Taxpayers List. A non-filer, or one never checked, gets the higher rate. Check the list every month or so and note the date.';

  @override
  String get hintVendorSearch => 'Search by name, NTN or CNIC';

  @override
  String get vendorsEmpty => 'No vendors yet.';

  @override
  String vendorAdded(String name) {
    return '$name is added.';
  }

  @override
  String get vendorSaved => 'Saved.';

  @override
  String get vendorKindCompany => 'Company';

  @override
  String get vendorKindAop => 'Partnership (AOP)';

  @override
  String get vendorKindIndividual => 'Individual';

  @override
  String get vendorKindForeign => 'Outside Pakistan';

  @override
  String get fieldNtn => 'NTN';

  @override
  String get fieldCnic => 'CNIC';

  @override
  String get filerYes => 'Filer';

  @override
  String get filerNo => 'Non-filer';

  @override
  String get filerUnknown => 'Not checked';

  @override
  String filerCheckAgain(String date) {
    return 'Check again, last checked $date';
  }

  @override
  String get vendorNoTaxId => 'No NTN or CNIC';

  @override
  String get vendorSwitchedOff => 'Switched off';

  @override
  String get addVendorTitle => 'Add a vendor';

  @override
  String get editVendorTitle => 'Change vendor';

  @override
  String get fieldVendorName => 'Name';

  @override
  String get fieldVendorKind => 'Type';

  @override
  String get fieldCountry => 'Country';

  @override
  String get hintForeignVendor =>
      'No Pakistani tax is kept back from a vendor outside Pakistan, so no NTN is needed.';

  @override
  String get hintNoTaxId =>
      'Without an NTN or CNIC, tax cannot be kept back from them.';

  @override
  String get fieldFilerStatus => 'Filer status';

  @override
  String get hintFilerUnknown =>
      'Until it is checked, the higher non-filer rate is used.';

  @override
  String get hintFilerChecked =>
      'The date you checked FBR\'s Active Taxpayers List.';

  @override
  String get fieldCheckedOn => 'Checked on';

  @override
  String get fieldEmailOptional => 'Email (optional)';

  @override
  String get fieldPhoneOptional => 'Phone (optional)';

  @override
  String get fieldNotesOptional => 'Notes (optional)';

  @override
  String get chequesTitle => 'Cheques';

  @override
  String get chequesIntro =>
      'Every cheque written, and where it stands. The payment itself is recorded as a normal entry and linked here.';

  @override
  String get actionIssueCheque => 'Record a cheque';

  @override
  String get chequeStatusesHelp =>
      'Issued: written and handed over. Presented: the payee has deposited it. Cleared: the money has left the bank. Bounced: the bank refused it. Cancelled: never used.';

  @override
  String get chequeFilterAll => 'All';

  @override
  String get chequeIssued => 'Issued';

  @override
  String get chequePresented => 'Presented';

  @override
  String get chequeCleared => 'Cleared';

  @override
  String get chequeBounced => 'Bounced';

  @override
  String get chequeCancelled => 'Cancelled';

  @override
  String get chequesOutstanding => 'Written but not yet cleared';

  @override
  String get chequesEmpty => 'No cheques here.';

  @override
  String chequeNumberShort(String number) {
    return 'No. $number';
  }

  @override
  String chequeClearedOn(String date) {
    return 'Cleared on $date';
  }

  @override
  String get chequeNotLinked => 'Not linked to a payment yet';

  @override
  String chequeLinkedTo(String number) {
    return 'Payment $number';
  }

  @override
  String get actionMarkPresented => 'Mark presented';

  @override
  String get actionMarkCleared => 'Mark cleared';

  @override
  String get actionMarkBounced => 'Mark bounced';

  @override
  String get actionCancelCheque => 'Cancel cheque';

  @override
  String get actionLinkPayment => 'Link to payment';

  @override
  String get chequeBounceTitle => 'Mark this cheque as bounced?';

  @override
  String get chequeBounceBody =>
      'The bank refused it, so the payee was not paid. If the payment was already recorded, reverse it from Transactions.';

  @override
  String get chequeCancelTitle => 'Cancel this cheque?';

  @override
  String get chequeCancelBody =>
      'For a cheque that was never used. It stays in the register, marked cancelled.';

  @override
  String chequeNowStatus(String number, String status) {
    return 'Cheque $number is now $status.';
  }

  @override
  String chequeLinked(String number) {
    return 'Linked to $number.';
  }

  @override
  String get chequeClearedTitle => 'When did it clear?';

  @override
  String get chequeClearedBody =>
      'The date the money left the bank, from the bank statement.';

  @override
  String get fieldClearedOn => 'Cleared on';

  @override
  String get linkPaymentTitle => 'Link to a payment';

  @override
  String get linkPaymentHint =>
      'Payments recorded from this cheque\'s bank account, newest first.';

  @override
  String get hintPaymentSearch => 'Search, then press Enter';

  @override
  String get linkPaymentNone => 'No payments found from this account.';

  @override
  String get issueChequeTitle => 'Record a cheque';

  @override
  String get issueChequeHint =>
      'Record the cheque here, and the payment itself as a normal entry. Then link the two.';

  @override
  String get fieldChequeAccount => 'Bank account';

  @override
  String get fieldChequeNumber => 'Cheque number';

  @override
  String get fieldPayableTo => 'Payable to';

  @override
  String get fieldChequeDate => 'Date on the cheque';

  @override
  String chequeIssuedDone(String number) {
    return 'Cheque $number recorded.';
  }

  @override
  String get settingsOwnerOnly =>
      'Only the owner can change people, taxes and ledger codes.';

  @override
  String get fixingDraft => 'Changing a saved draft';

  @override
  String get fixingSentBack => 'Sent back to be fixed';

  @override
  String fixingReason(String reason) {
    return 'Why: $reason';
  }

  @override
  String get fixingHint =>
      'Change what is wrong, then save. It is sent for approval again, or posted if you may post your own entries.';

  @override
  String get entryDraftExplain =>
      'A draft, not sent yet. Open it to finish or change it.';

  @override
  String get entryPendingExplain =>
      'Waiting for approval. If something is wrong, take it back, fix it, and send it again. Only the person who sent it can do this.';

  @override
  String get entryRejectedExplain =>
      'Sent back by the approver. Open it to see why, fix it, and send it again.';

  @override
  String get actionTakeBack => 'Take back to fix';

  @override
  String get actionFixAndResend => 'Fix and send again';

  @override
  String get taxesTitle => 'Taxes';

  @override
  String get taxesIntro =>
      'The taxes the company pays, and the ones it keeps back from people it pays. Each card says in plain words what the tax does.';

  @override
  String get actionAddTax => 'Add tax';

  @override
  String get taxesShowOld => 'Show ended and earlier rates';

  @override
  String get taxesEmpty =>
      'No taxes yet. The accountant\'s rates are added here.';

  @override
  String get taxSaved => 'Saved.';

  @override
  String get taxKindWithholding => 'Withholding, kept back';

  @override
  String get taxKindFinal => 'Final tax';

  @override
  String get taxKindAdvance => 'Advance tax';

  @override
  String get taxKindSalesTax => 'Sales tax';

  @override
  String get taxKindFed => 'FED';

  @override
  String get taxKindOther => 'Other';

  @override
  String get taxInForce => 'In force';

  @override
  String taxStarts(String date) {
    return 'Starts $date';
  }

  @override
  String taxEnded(String date) {
    return 'Ended $date';
  }

  @override
  String taxRates(String filer, String nonFiler) {
    return '$filer% for a filer, $nonFiler% for a non-filer';
  }

  @override
  String taxRatesFixed(String filer, String nonFiler) {
    return 'Fixed $filer for a filer, $nonFiler for a non-filer';
  }

  @override
  String get taxBasisOurs =>
      'Taken from us, so our own filer status sets the rate.';

  @override
  String get taxBasisPayee =>
      'Kept back by us from the payee, so their filer status sets the rate.';

  @override
  String get taxBasisOursShort => 'Taken from us';

  @override
  String get taxBasisPayeeShort => 'Kept back from the payee';

  @override
  String get taxAppliesIn => 'On money coming in';

  @override
  String get taxAppliesOut => 'On money going out';

  @override
  String get taxAppliesBoth => 'On money in and out';

  @override
  String get taxBoth => 'Both';

  @override
  String taxPostsTo(String account) {
    return 'Posts to $account';
  }

  @override
  String taxPeriodOpen(String from) {
    return 'From $from';
  }

  @override
  String taxPeriod(String from, String to) {
    return '$from to $to';
  }

  @override
  String get taxRulesTitle => 'When the entry form suggests it';

  @override
  String get taxNoRules =>
      'Never suggested. Add a rule, or it can only be added to an entry by hand.';

  @override
  String get ruleMoneyIn => 'Money in';

  @override
  String get ruleMoneyOut => 'Money out';

  @override
  String get ruleAnyCurrency => 'Any currency';

  @override
  String get ruleForeignOnly => 'Foreign currency';

  @override
  String get ruleRupeesOnly => 'Rupees only';

  @override
  String get ruleAnyAccount => 'Any account';

  @override
  String get ruleAnyCategory => 'Any category';

  @override
  String get actionNewRate => 'Change the rate from a date';

  @override
  String get actionAddRule => 'Add a rule';

  @override
  String get actionEndTax => 'End this tax';

  @override
  String newRateTitle(String code) {
    return 'New rate for $code';
  }

  @override
  String get newRateHint =>
      'For a budget change. Entries before the start date keep the old rate; entries from it get the new one.';

  @override
  String get fieldNewRateFrom => 'New rate starts on';

  @override
  String newRateOldEnds(String code, String date) {
    return 'The current $code rate will end on $date.';
  }

  @override
  String get actionSaveNewRate => 'Save new rate';

  @override
  String get fieldRateFiler => 'Rate for a filer';

  @override
  String get fieldRateNonFiler => 'Rate for a non-filer';

  @override
  String get errRateShape => 'A number, up to four decimal places.';

  @override
  String endTaxTitle(String code) {
    return 'End $code?';
  }

  @override
  String get endTaxHint =>
      'For a tax that no longer applies at all. It is not suggested or accepted on entries after this day. Entries before it keep it.';

  @override
  String get fieldLastDay => 'Last day it applies';

  @override
  String addRuleTitle(String code) {
    return 'When to suggest $code';
  }

  @override
  String get addRuleHint =>
      'The entry form suggests this tax when an entry matches all of these. \"Any\" means it does not matter.';

  @override
  String get fieldRuleCurrency => 'Currency';

  @override
  String get fieldRuleAccount => 'Paid from or into';

  @override
  String get fieldRuleCategory => 'Category';

  @override
  String get addTaxTitleFull => 'Add a tax';

  @override
  String get addTaxHint =>
      'For a tax the accountant names. To change the rate of one that exists, use \"New rate from a date\" on it instead.';

  @override
  String get fieldTaxName => 'Name';

  @override
  String get fieldTaxCode => 'Short code';

  @override
  String get hintTaxCode => 'Shown on entries, such as 153-IT';

  @override
  String get fieldLawReference => 'Law reference (optional)';

  @override
  String get hintLawReference => 'Such as ITO 2001 s.153';

  @override
  String get fieldTaxKind => 'Kind';

  @override
  String get fieldTaxAuthority => 'Collected by';

  @override
  String get fieldTaxAppliesTo => 'Applies to';

  @override
  String get fieldTaxBasis => 'Who it is about';

  @override
  String get fieldTaxLedger => 'Posts to';

  @override
  String get hintTaxLedger =>
      'The ledger account the accountant gives for this tax.';

  @override
  String get hintTaxLedgerNeeded => 'Choose the ledger account it posts to.';

  @override
  String get fieldTaxFrom => 'In force from';

  @override
  String get fieldReturnSection => 'Return section (optional)';

  @override
  String get hintReturnSection =>
      'The section code the quarterly withholding statement uses.';

  @override
  String get fieldAdjustable => 'Can be claimed back';

  @override
  String get hintAdjustable =>
      'On if this tax counts against our income tax later. Off if it is a final cost.';

  @override
  String get errRequired => 'Fill this in.';

  @override
  String get ledgerTitle => 'Ledger codes';

  @override
  String get ledgerIntro =>
      'The chart of accounts: every amount in the books is filed under one of these codes, grouped under headings.';

  @override
  String get actionAddCode => 'Add code';

  @override
  String get ledgerSearchHint => 'Search by code or name';

  @override
  String get ledgerShowOff => 'Show switched-off codes';

  @override
  String get ledgerSaved => 'Saved.';

  @override
  String get ledgerClass1 => 'Assets';

  @override
  String get ledgerClass2 => 'Liabilities';

  @override
  String get ledgerClass3 => 'Equity';

  @override
  String get ledgerClass4 => 'Income';

  @override
  String get ledgerClass5 => 'Cost of services';

  @override
  String get ledgerClass6 => 'Administrative expenses';

  @override
  String get ledgerClass7 => 'Selling and marketing';

  @override
  String get ledgerClass8 => 'Finance costs and other';

  @override
  String get ledgerClass9 => 'Taxation';

  @override
  String get ledgerNoMatch => 'No code matches that.';

  @override
  String get ledgerEmpty => 'No ledger codes yet.';

  @override
  String get ledgerHeadingExplain =>
      'A heading only groups the codes under it. Nothing is filed under a heading itself.';

  @override
  String get ledgerBuiltIn => 'Built in';

  @override
  String get ledgerBuiltInExplain =>
      'Posting, transfers, tax or the opening entry depend on this code, so its name stays and it stays on.';

  @override
  String get ledgerOnEntryForm => 'On the entry form';

  @override
  String get ledgerOnEntryFormExplain =>
      'People can pick this as what the money was for when they make an entry.';

  @override
  String get ledgerSwitchedOff => 'Switched off';

  @override
  String get ledgerSwitchedOffExplain =>
      'Not offered for new entries. Entries already filed under it keep it.';

  @override
  String get actionRename => 'Rename';

  @override
  String get ledgerAddTitle => 'Add a ledger code';

  @override
  String get ledgerAddHint =>
      'Use a code the accountant gave you. Its first digit says what kind it is, for example 6 for an administrative expense.';

  @override
  String get fieldLedgerCode => 'Code';

  @override
  String get ledgerCodeHelp => 'Four digits, such as 6960.';

  @override
  String ledgerGoesUnder(String group) {
    return 'Goes under $group';
  }

  @override
  String get errLedgerCodeShape =>
      'Use four digits that do not start with 0, such as 6960.';

  @override
  String get fieldLedgerName => 'Name';

  @override
  String get errLedgerNameShort => 'Give it a name of at least 3 letters.';

  @override
  String get ledgerAddToEntryForm => 'Show it on the entry form';

  @override
  String get ledgerAddToEntryFormHint =>
      'So people can pick it as what the money was for. Leave it off for a code only the accountant uses.';

  @override
  String ledgerRenameTitle(String code) {
    return 'Rename $code';
  }

  @override
  String ledgerRenameHint(String code) {
    return 'Entries already filed under $code keep the code and show the new name.';
  }

  @override
  String ledgerSwitchOffTitle(String code) {
    return 'Switch off $code?';
  }

  @override
  String get ledgerSwitchOffHint =>
      'It leaves the entry form and cannot be used for new entries. Entries already filed under it keep it. You can switch it back on later.';

  @override
  String get findOpen => 'Find on this screen (Ctrl+F)';

  @override
  String get findHint => 'Find on this screen';

  @override
  String get findNoMatches => 'No matches';

  @override
  String findCount(int current, int total) {
    return '$current of $total';
  }

  @override
  String get findPrevious => 'Previous match (Shift+Enter)';

  @override
  String get findNext => 'Next match (Enter)';

  @override
  String get findClose => 'Close (Esc)';

  @override
  String get findScopeNote =>
      'Finds what this screen shows. To search every entry, use Search on Transactions.';

  @override
  String get actionAddHeading => 'Add heading';

  @override
  String get actionImportOrExport => 'Import or export';

  @override
  String get actionDownloadTemplate => 'Download the template';

  @override
  String get actionDownloadCurrent => 'Download the current list';

  @override
  String get actionImportFile => 'Import a file';

  @override
  String get settingsIntro =>
      'Set up who can sign in, the taxes the company deals with, and the codes the books are kept in. Only the owner sees this.';

  @override
  String get settingsBack => 'All settings';

  @override
  String get settingsPeopleExplain =>
      'Who can sign in, and what each person may do.';

  @override
  String settingsPeopleSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people can sign in',
      one: '1 person can sign in',
    );
    return '$_temp0';
  }

  @override
  String get settingsTaxesExplain =>
      'The taxes the company pays or keeps back, their rates, and when the entry form suggests them.';

  @override
  String settingsTaxesSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count taxes in force',
      one: '1 tax in force',
      zero: 'No taxes in force yet',
    );
    return '$_temp0';
  }

  @override
  String get settingsLedgerExplain =>
      'The chart of accounts: the codes and headings every amount is filed under.';

  @override
  String settingsLedgerSummary(int codes, int headings) {
    return '$codes codes under $headings headings';
  }

  @override
  String get settingsImportExplain =>
      'Ledger codes and taxes in and out as spreadsheet files, for the accountant.';

  @override
  String get settingsImportSummary =>
      'CSV files that open in Excel or Google Sheets';

  @override
  String get settingsAuditNote =>
      'Every change made here is kept in the audit log with who made it and when.';

  @override
  String get bulkTitle => 'Import and export';

  @override
  String get bulkIntro =>
      'Move ledger codes and taxes in and out as spreadsheet files. Nothing is saved until you have seen what a file will change, row by row, and confirmed it.';

  @override
  String get bulkStep1 =>
      'Download the template to start a new list, or the current list to change what is there.';

  @override
  String get bulkStep2 =>
      'Fill it in or change it in Excel or Google Sheets. Keep the first two rows: the column names and the example row. Save it as \"CSV UTF-8\".';

  @override
  String get bulkStep3 =>
      'Import it. Check what each row will do, then save. Rows with a problem are skipped and say why.';

  @override
  String get bulkLedgerExplain =>
      'One row per code or heading. New codes are added and existing ones are updated. Nothing is deleted: a code is switched off with \"Switched on: no\".';

  @override
  String get bulkTaxesExplain =>
      'One row per tax and rule. A new rate needs a start date after the current one; the old rate then ends the day before. Taxes not in the file stay as they are.';

  @override
  String bulkDownloaded(String file) {
    return 'Downloaded $file.';
  }

  @override
  String bulkPreviewTitle(String file) {
    return 'Check before saving: $file';
  }

  @override
  String get bulkPreviewHint =>
      'Nothing is saved yet. This is what the file will do to each row.';

  @override
  String bulkCountAdd(int count) {
    return '$count new';
  }

  @override
  String bulkCountUpdate(int count) {
    return '$count changed';
  }

  @override
  String bulkCountUnchanged(int count) {
    return '$count no change';
  }

  @override
  String bulkCountSkip(int count) {
    return '$count skipped';
  }

  @override
  String get bulkShowUnchanged => 'Show rows with no change';

  @override
  String get bulkNothingToShow => 'Every row is already as the file says.';

  @override
  String get bulkNothingToSave => 'There is nothing to save from this file.';

  @override
  String bulkSaveChanges(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Save $count changes',
      one: 'Save 1 change',
      zero: 'Nothing to save',
    );
    return '$_temp0';
  }

  @override
  String bulkSaved(int added, int updated, int skipped) {
    return 'Saved: $added new, $updated changed, $skipped skipped.';
  }

  @override
  String get bulkActionAdd => 'New';

  @override
  String get bulkActionUpdate => 'Changed';

  @override
  String get bulkActionUnchanged => 'No change';

  @override
  String get bulkActionSkip => 'Skipped';

  @override
  String bulkRow(int number) {
    return 'Row $number';
  }

  @override
  String bulkRows(String numbers) {
    return 'Rows $numbers';
  }

  @override
  String get ledgerHowTitle => 'How the codes are arranged';

  @override
  String get ledgerHowDigits =>
      'The first digit says what kind of account it is: 1 assets, 2 liabilities, 3 equity, 4 income, 5 to 9 costs.';

  @override
  String get ledgerHowHeadings =>
      'Headings, shown with a folder, group the codes under them. Nothing is filed under a heading itself.';

  @override
  String get ledgerHowBuiltIn =>
      'Built-in codes keep their name and stay on, because posting, transfers, tax and the opening balances depend on them.';

  @override
  String get ledgerHowSwitchOff =>
      'Nothing is deleted. A code no longer needed is switched off, and older entries keep it.';

  @override
  String get ledgerAddHeadingTitle => 'Add a heading';

  @override
  String get ledgerAddHeadingHint =>
      'A heading groups codes, for example 1130 Advances, deposits and prepayments. Use a code the accountant gave you.';

  @override
  String get fieldLedgerParent => 'Sits under';

  @override
  String get hintLedgerParent =>
      'The heading it is grouped under. Only headings of the same kind that come before it can hold it.';

  @override
  String get ledgerParentNearest => 'The nearest heading before it (automatic)';

  @override
  String ledgerEditTitle(String code) {
    return 'Change $code';
  }

  @override
  String ledgerEditHint(String code) {
    return 'The code $code itself never changes, so entries filed under it keep it and show the new name.';
  }

  @override
  String get ledgerSwitchOffHeadingHint =>
      'A heading can be switched off once nothing under it is on. You can switch it back on later.';

  @override
  String get taxHowTitle => 'How taxes work here';

  @override
  String get taxHowFiler =>
      'Each tax has a rate for filers and a higher rate for non-filers: anyone not on FBR\'s Active Taxpayers List.';

  @override
  String get taxHowRates =>
      'A rate is never edited. \"Change the rate from a date\" ends the old rate the day before, so older entries keep the rate they were made at.';

  @override
  String get taxHowRules =>
      'Rules say when the entry form suggests a tax. The person making the entry can still remove it or change the amount to what was really taken.';

  @override
  String get taxHowEntries =>
      'Posted entries keep the tax they were saved with. Nothing here changes the books.';

  @override
  String get taxRulesExplain =>
      'When an entry matches one of these, the entry form adds this tax by itself. A rule is switched off, never deleted.';

  @override
  String get taxFactRate => 'Rate';

  @override
  String get taxFactKind => 'Kind';

  @override
  String get taxFactRecorded => 'Recorded in';

  @override
  String get taxFactDates => 'Dates';

  @override
  String taxPaidTo(String authority) {
    return 'paid to $authority';
  }

  @override
  String taxPercent(String rate) {
    return '$rate%';
  }

  @override
  String taxFixed(String amount) {
    return 'PKR $amount';
  }

  @override
  String get taxAuthorityFbr => 'FBR';

  @override
  String get taxAuthorityPra => 'PRA';

  @override
  String get taxAuthoritySrb => 'SRB';

  @override
  String get taxAuthorityIct => 'ICT';

  @override
  String get taxAuthorityBank => 'the bank';

  @override
  String get taxAuthorityOther => 'the tax office';

  @override
  String taxSayKeepBack(String rate, String nonFiler, String authority) {
    return 'When we pay someone, we keep back $rate of the payment ($nonFiler if they are not a filer) and pay it to $authority for them.';
  }

  @override
  String taxSayCollect(String rate, String nonFiler, String authority) {
    return 'When money comes in, the payer adds $rate ($nonFiler if they are not a filer), which we pay to $authority.';
  }

  @override
  String taxSayHeldBoth(String rate, String nonFiler, String authority) {
    return 'On money in and out, $rate ($nonFiler if the other side is not a filer) is held back and paid to $authority.';
  }

  @override
  String taxSayTakenIn(String rate, String nonFiler) {
    return 'When money comes in, $rate of it is taken as tax ($nonFiler if we are not a filer).';
  }

  @override
  String taxSayTakenOut(String rate, String nonFiler) {
    return 'When we pay, $rate more is charged to us as tax ($nonFiler if we are not a filer).';
  }

  @override
  String taxSayTakenBoth(String rate, String nonFiler) {
    return 'On money in and out, $rate is taken from us as tax ($nonFiler if we are not a filer).';
  }

  @override
  String get taxSayNotOurCost =>
      'It is not our cost: we only hold it until it is paid over.';

  @override
  String get taxSayClaimable => 'We can claim it back against our income tax.';

  @override
  String get taxSayFinalCost => 'It is a final cost: we cannot claim it back.';

  @override
  String get balanceHidden => 'Hidden';

  @override
  String get balancesHiddenTip =>
      'The owner has hidden company balances for your login. They can change this under Settings, People.';

  @override
  String get dashboardBalancesHiddenTitle =>
      'Balances are hidden for your login';

  @override
  String get dashboardBalancesHiddenDetail =>
      'You can still record entries and see them in Transactions. The owner can show balances to you under Settings, People.';

  @override
  String get accountsBalancesHidden =>
      'Balances are hidden for your login. You can still choose these accounts on an entry. The owner can change this under Settings, People.';

  @override
  String get entrySavedOverLimit =>
      'Above your posting limit, so it was sent for approval.';

  @override
  String entryPostLimitNote(String amount) {
    return 'You post your own entries up to $amount. A larger one is sent for approval.';
  }

  @override
  String get dialogSectionPermissions => 'What they may do';

  @override
  String get fieldSeesBalances => 'Can see company balances';

  @override
  String get hintSeesBalances =>
      'On: sees cash held, money in and out this month, and each account\'s balance. Off: still records and sees entries, but not these figures.';

  @override
  String get hintStaffPostsOwn =>
      'On: their own entries go straight into the books, up to the limit below. Off: someone else approves every entry. Never anyone else\'s entries.';

  @override
  String get fieldPostingLimit => 'Posting limit (PKR)';

  @override
  String get hintPostingLimit =>
      'The biggest own entry they may post without approval. Leave empty for no limit. A limit is recommended: an entry nobody else checks is how mistakes reach the books.';

  @override
  String get peoplePostsOwnUpTo => 'Posts own entries up to';

  @override
  String get peoplePostsOwnAnyAmount => 'Posts own entries, any amount';

  @override
  String get peopleBalancesHidden => 'Balances hidden';

  @override
  String get capSeeBalances => 'See company balances';
}
