import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/l10n/l10n.dart';
import '../../data/models/dispute.dart';

import 'package:talkacharya_ui/talkacharya_ui.dart';

/// Labels, icons and colours for reports — one place so the hub, the form and
/// the detail page always describe a report the same way.
extension DisputeTypeUi on DisputeType {
  /// The types on offer now: the team's list, or the app's own.
  static List<DisputeType> offered() => [
    for (final key in Masters.keys('report_type', [
      for (final t in DisputeType.builtin) t.wire,
    ]))
      DisputeType(key),
  ];

  String label(AppLocalizations l) => Masters.label(
    'report_type',
    wire,
    language: l.localeName,
    builtin: switch (wire) {
      'billing' => l.reportTypeBilling,
      'quality' => l.reportTypeQuality,
      'conduct' => l.reportTypeConduct,
      'no_show' => l.reportTypeNoShow,
      'technical' => l.reportTypeTechnical,
      _ => '',
    },
  );

  String hint(AppLocalizations l) => Masters.hint(
    'report_type',
    wire,
    language: l.localeName,
    builtin: switch (wire) {
      'billing' => l.reportTypeBillingHint,
      'quality' => l.reportTypeQualityHint,
      'conduct' => l.reportTypeConductHint,
      'no_show' => l.reportTypeNoShowHint,
      'technical' => l.reportTypeTechnicalHint,
      _ => '',
    },
  );

  IconData get icon => switch (wire) {
    'billing' => Icons.receipt_long_rounded,
    'quality' => Icons.sentiment_dissatisfied_rounded,
    'conduct' => Icons.report_gmailerrorred_rounded,
    'no_show' => Icons.person_off_rounded,
    'technical' => Icons.wifi_off_rounded,
    _ => Icons.flag_rounded,
  };

  AstroHue get hue => switch (wire) {
    'billing' => AstroPalette.money,
    'quality' => AstroPalette.career,
    'conduct' => AstroPalette.love,
    'no_show' => AstroPalette.fire,
    'technical' => AstroPalette.air,
    _ => AstroPalette.water,
  };
}

extension DisputeStatusUi on DisputeStatus {
  String label(AppLocalizations l) => switch (this) {
    DisputeStatus.open => l.disputeStatusOpen,
    DisputeStatus.investigating => l.disputeStatusInvestigating,
    DisputeStatus.resolved => l.disputeStatusResolved,
    DisputeStatus.rejected => l.disputeStatusRejected,
  };

  String headline(AppLocalizations l) => switch (this) {
    DisputeStatus.open => l.disputeHeadlineOpen,
    DisputeStatus.investigating => l.disputeHeadlineInvestigating,
    DisputeStatus.resolved => l.disputeHeadlineResolved,
    DisputeStatus.rejected => l.disputeHeadlineRejected,
  };

  IconData get icon => switch (this) {
    DisputeStatus.open => Icons.mark_email_read_rounded,
    DisputeStatus.investigating => Icons.manage_search_rounded,
    DisputeStatus.resolved => Icons.verified_rounded,
    DisputeStatus.rejected => Icons.task_alt_rounded,
  };

  AstroHue get hue => switch (this) {
    DisputeStatus.open => AstroPalette.money,
    DisputeStatus.investigating => AstroPalette.career,
    DisputeStatus.resolved => AstroPalette.health,
    DisputeStatus.rejected => AstroPalette.air,
  };
}

String disputeStepLabel(AppLocalizations l, String type) => switch (type) {
  'raised' => l.disputeStepRaised,
  'reviewing' => l.disputeStepReviewing,
  'resolved' => l.disputeStepResolved,
  'rejected' => l.disputeStepRejected,
  _ => type,
};

/// "12 Sep 2026" / "12 Sep, 4:30 pm" in the app locale.
String disputeDate(BuildContext context, DateTime? at, {bool time = false}) {
  if (at == null) return '';
  final locale = Localizations.localeOf(context).toLanguageTag();
  final local = at.toLocal();
  return time
      ? DateFormat('d MMM, h:mm a', locale).format(local)
      : DateFormat('d MMM yyyy', locale).format(local);
}

/// Small rounded status pill.
class DisputeStatusChip extends StatelessWidget {
  const DisputeStatusChip({required this.status, super.key});

  final DisputeStatus status;

  @override
  Widget build(BuildContext context) {
    final hue = status.hue;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: hue.tint(0.13),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        status.label(context.l10n),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: hue.end,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
