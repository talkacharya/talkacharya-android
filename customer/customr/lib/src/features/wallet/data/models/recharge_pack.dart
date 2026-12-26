import 'package:equatable/equatable.dart';

/// `GET /app/wallet/packs` → the whole payload.
class WalletPacks extends Equatable {
  const WalletPacks({
    required this.currency,
    required this.minRecharge,
    this.packs = const [],
    this.offers = const [],
    this.gstPercent,
  });

  final String currency;
  final double minRecharge;
  final List<RechargePack> packs;
  final List<WalletOffer> offers;

  /// GST added on top of a recharge; null when the server wasn't reached.
  final double? gstPercent;

  factory WalletPacks.fromJson(Map<String, dynamic> json) {
    return WalletPacks(
      currency: '${json['currency'] ?? 'INR'}',
      minRecharge: double.tryParse('${json['min_recharge'] ?? 100}') ?? 100,
      packs: (json['packs'] as List<dynamic>? ?? const [])
          .map((e) => RechargePack.fromJson(e as Map<String, dynamic>))
          .toList(),
      offers: (json['offers'] as List<dynamic>? ?? const [])
          .map((e) => WalletOffer.fromJson(e as Map<String, dynamic>))
          .toList(),
      gstPercent: double.tryParse('${json['gst_percent']}'),
    );
  }

  @override
  List<Object?> get props => [currency, minRecharge, packs, offers, gstPercent];
}

class RechargePack extends Equatable {
  const RechargePack({
    required this.amount,
    required this.currency,
    this.bonus = 0,
    this.bonusPercent = 0,
    this.starter = false,
    this.popular = false,
    this.recommended = false,
    this.minutes,
    this.offerCode,
  });

  final int amount;
  final String currency;
  final int bonus;
  final int bonusPercent;
  final bool starter;

  /// Among the amounts customers add most.
  final bool popular;
  final bool recommended;

  /// How long this lasts with the astrologer the packs were asked for, extra
  /// included; null for the ordinary packs.
  final int? minutes;
  final String? offerCode;

  int get total => amount + bonus;
  bool get hasBonus => bonus > 0;

  factory RechargePack.fromJson(Map<String, dynamic> json) {
    int n(dynamic v) => (double.tryParse('${v ?? 0}') ?? 0).round();
    return RechargePack(
      amount: n(json['amount']),
      currency: '${json['currency'] ?? 'INR'}',
      bonus: n(json['bonus']),
      bonusPercent: n(json['bonus_percent']),
      starter: json['starter'] == true,
      popular: json['popular'] == true,
      recommended: json['recommended'] == true,
      minutes: (json['minutes'] as num?)?.toInt(),
      offerCode: json['offer_code'] as String?,
    );
  }

  /// Minutes of an astrologer's time at [perMinute], for when the server can't
  /// be asked. No extras: only the server knows what it would credit.
  static List<RechargePack> forRate({
    required double perMinute,
    required int minRecharge,
    required String currency,
  }) {
    int amountFor(int minutes) {
      final raw = perMinute * minutes;
      final step = raw <= 200 ? 50 : 100;
      final rounded = (raw / step).ceil() * step;
      return rounded < minRecharge ? minRecharge : rounded;
    }

    final amounts = {
      for (final m in const [5, 10, 15, 20, 30, 60]) amountFor(m),
    }.toList()..sort();
    return [
      for (final a in amounts)
        RechargePack(
          amount: a,
          currency: currency,
          minutes: (a / perMinute).floor(),
          recommended: a == amountFor(10),
        ),
    ];
  }

  /// Client fallback ladder if the packs endpoint is unavailable.
  static List<RechargePack> fallback({
    required int minRecharge,
    required String currency,
  }) {
    final base = minRecharge < 100 ? 100 : minRecharge;
    return [
      RechargePack(amount: base, currency: currency, starter: true),
      RechargePack(amount: base * 5, currency: currency),
      RechargePack(amount: base * 10, currency: currency),
      RechargePack(amount: base * 20, currency: currency),
    ];
  }

  @override
  List<Object?> get props => [
    amount,
    currency,
    bonus,
    popular,
    recommended,
    minutes,
  ];
}

/// `POST /app/wallet/recharge/quote` → what an amount would add, before paying.
class RechargeQuote extends Equatable {
  const RechargeQuote({
    required this.amount,
    this.bonus = 0,
    this.offerCode,
    this.offerTitle,
  });

  final double amount;
  final double bonus;
  final String? offerCode;
  final String? offerTitle;

  factory RechargeQuote.fromJson(Map<String, dynamic> json) => RechargeQuote(
    amount: double.tryParse('${json['amount'] ?? 0}') ?? 0,
    bonus: double.tryParse('${json['bonus'] ?? 0}') ?? 0,
    offerCode: json['offer_code'] as String?,
    offerTitle: json['offer_title'] as String?,
  );

  @override
  List<Object?> get props => [amount, bonus, offerCode];
}

class WalletOffer extends Equatable {
  const WalletOffer({
    required this.code,
    required this.title,
    this.kind = 'offer',
    this.amount,
    this.percentage,
    this.minRecharge,
  });

  final String code;
  final String title;
  final String kind;
  final double? amount;
  final double? percentage;
  final double? minRecharge;

  factory WalletOffer.fromJson(Map<String, dynamic> json) {
    double? d(dynamic v) => v == null ? null : double.tryParse('$v');
    return WalletOffer(
      code: '${json['code'] ?? ''}',
      title: '${json['title'] ?? ''}',
      kind: '${json['kind'] ?? 'offer'}',
      amount: d(json['amount']),
      percentage: d(json['percentage']),
      minRecharge: d(json['min_recharge']),
    );
  }

  @override
  List<Object?> get props => [code, title, amount, percentage, minRecharge];
}
