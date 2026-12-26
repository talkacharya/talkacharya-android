import 'package:equatable/equatable.dart';

/// A recharge suggestion for the "Add money, get bonus" strip.
///
/// From `GET /app/wallet/packs`. [suggestionsFor] stands in when that fails:
/// plain amounts, no extras, since only the server knows what it would credit.
class RechargePack extends Equatable {
  const RechargePack({
    required this.amount,
    required this.currency,
    this.bonus = 0,
    this.badge,
  });

  final int amount;
  final String currency;
  final int bonus;
  final String? badge;

  int get total => amount + bonus;
  bool get hasBonus => bonus > 0;

  /// From `GET /app/wallet/packs` → `packs[]`
  /// (`{amount, bonus, total, currency, offer_code, starter}`, all strings).
  factory RechargePack.fromJson(Map<String, dynamic> json) {
    int n(dynamic v) => (double.tryParse('${v ?? 0}') ?? 0).round();
    return RechargePack(
      amount: n(json['amount']),
      currency: '${json['currency'] ?? 'INR'}',
      bonus: n(json['bonus']),
      badge: json['recommended'] == true
          ? recommendedBadge
          : json['popular'] == true
          ? popularBadge
          : null,
    );
  }

  static const recommendedBadge = 'recommended';
  static const popularBadge = 'popular';

  static List<RechargePack> suggestionsFor({
    required int minRecharge,
    required String currency,
  }) {
    final base = minRecharge < 100 ? 100 : minRecharge;
    return [
      RechargePack(amount: base, currency: currency),
      RechargePack(amount: base * 5, currency: currency),
      RechargePack(amount: base * 10, currency: currency),
      RechargePack(amount: base * 20, currency: currency),
    ];
  }

  @override
  List<Object?> get props => [amount, currency, bonus];
}
