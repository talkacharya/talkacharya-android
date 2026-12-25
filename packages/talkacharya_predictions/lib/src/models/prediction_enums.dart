/// The part of life a prediction is about: a key of the `prediction_area` list,
/// which the team may add to. The ones the app was built with have names here.
///
/// Every key has one instance ([fromWire]), so areas compare with `==` and can
/// be matched in a `switch`.
class PredictionArea {
  const PredictionArea._(this.wire);

  static const career = PredictionArea._('career');
  static const marriageLove = PredictionArea._('marriage_love');
  static const finance = PredictionArea._('finance');
  static const health = PredictionArea._('health');
  static const education = PredictionArea._('education');
  static const general = PredictionArea._('general');

  /// The ones the app was built with.
  static const values = [
    career,
    marriageLove,
    finance,
    health,
    education,
    general,
  ];

  static final _known = {for (final a in values) a.wire: a};

  static PredictionArea fromWire(String v) =>
      v.isEmpty ? general : _known.putIfAbsent(v, () => PredictionArea._(v));

  final String wire;

  @override
  String toString() => 'PredictionArea($wire)';
}

enum PredictionPeriod {
  month,
  quarter,
  year;

  static PredictionPeriod fromWire(String v) => switch (v) {
    'month' => PredictionPeriod.month,
    'quarter' => PredictionPeriod.quarter,
    _ => PredictionPeriod.year,
  };

  String get wire => name;
}

enum PredictionStatus {
  requested,
  drafting,
  inReview,
  delivered,
  rejected,
  refunded;

  static PredictionStatus fromWire(String v) => switch (v) {
    'requested' => PredictionStatus.requested,
    'drafting' => PredictionStatus.drafting,
    'in_review' => PredictionStatus.inReview,
    'delivered' => PredictionStatus.delivered,
    'rejected' => PredictionStatus.rejected,
    'refunded' => PredictionStatus.refunded,
    _ => PredictionStatus.requested,
  };

  bool get isOpen =>
      this == PredictionStatus.requested ||
      this == PredictionStatus.drafting ||
      this == PredictionStatus.inReview;

  bool get isDelivered => this == PredictionStatus.delivered;
}

enum SubscriptionStatus {
  none,
  active,
  paused,
  cancelled;

  static SubscriptionStatus fromWire(String? v) => switch (v) {
    'active' => SubscriptionStatus.active,
    'paused' => SubscriptionStatus.paused,
    'cancelled' => SubscriptionStatus.cancelled,
    _ => SubscriptionStatus.none,
  };
}
