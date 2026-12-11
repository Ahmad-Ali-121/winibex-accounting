import 'package:flutter/material.dart';

import '../money/money.dart';
import '../theme/app_theme.dart';
import '../../l10n/generated/app_localizations.dart';
import 'money_text.dart';

/// Where a balance would be, for a login the owner has not allowed to see
/// company balances. The server leaves the figure out; this only says so,
/// with a lock and a tooltip on who can change it. Decision 070.
class HiddenAmount extends StatelessWidget {
  const HiddenAmount({super.key, this.size = 14});

  final double size;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.colors;

    return Tooltip(
      message: l10n.balancesHiddenTip,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.lock_outline, size: AppSizes.iconSmall, color: colors.textMuted),
          const SizedBox(width: AppSpacing.xs),
          Text(
            l10n.balanceHidden,
            style: AppText.amount(context, size: size, weight: FontWeight.w500).copyWith(color: colors.textMuted),
          ),
        ],
      ),
    );
  }
}

/// A balance, or [HiddenAmount] when the server left it out.
class BalanceText extends StatelessWidget {
  const BalanceText(
    this.amount, {
    super.key,
    this.size = 14,
    this.weight = FontWeight.w500,
    this.withCurrency = false,
    this.muted = false,
  });

  final Money? amount;
  final double size;
  final FontWeight weight;
  final bool withCurrency;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    final value = amount;
    if (value == null) return HiddenAmount(size: size);
    return MoneyText(value, size: size, weight: weight, withCurrency: withCurrency, muted: muted);
  }
}
