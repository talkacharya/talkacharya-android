import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/util/money.dart';
import '../../../../shared/widgets/settings_widgets.dart';
import '../../../consultations/presentation/widgets/consultation_style.dart';
import '../../data/earnings_api.dart';
import '../../data/earnings_models.dart';
import 'earnings_widgets.dart';

import 'package:talkacharya_ui/talkacharya_ui.dart';

/// The earnings statement, astrologer side: what they get, service by service.
/// Fees, GST and TDS are taken care of on the server and never listed here.

/// Label, colour and icon for a [StatementStatuses] value.
({String label, Color color, IconData icon}) statementStatusStyle(
  BuildContext context,
  String status,
) {
  final l = context.l10n;
  final brand = context.brand;
  return switch (status) {
    StatementStatuses.credited => (
      label: l.earnStatusCredited,
      color: brand.online,
      icon: Icons.check_circle_rounded,
    ),
    StatementStatuses.processing => (
      label: l.earnStatusProcessing,
      color: AstroPalette.career.end,
      icon: Icons.sync_rounded,
    ),
    StatementStatuses.failed => (
      label: l.earnStatusFailed,
      color: brand.live,
      icon: Icons.error_rounded,
    ),
    StatementStatuses.onHold => (
      label: l.earnStatusOnHold,
      color: AstroPalette.money.end,
      icon: Icons.pause_circle_rounded,
    ),
    StatementStatuses.clearing => (
      label: l.earnStatusClearing,
      color: brand.inkMuted,
      icon: Icons.hourglass_top_rounded,
    ),
    StatementStatuses.ready => (
      label: l.earnStatusReady,
      color: AstroPalette.health.end,
      icon: Icons.task_alt_rounded,
    ),
    _ => (
      label: l.earnStatusUpcoming,
      color: AstroPalette.money.end,
      icon: Icons.schedule_rounded,
    ),
  };
}

class StatementStatusChip extends StatelessWidget {
  const StatementStatusChip({required this.status, super.key});

  final String status;

  @override
  Widget build(BuildContext context) {
    final s = statementStatusStyle(context, status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: s.color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(s.icon, size: 13, color: s.color),
          const SizedBox(width: 4),
          Text(
            s.label,
            style: TextStyle(
              color: s.color,
              fontSize: 11,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

/// Label, icon and colour of a statement service.
({String label, IconData icon, AstroHue hue}) serviceStyle(
  BuildContext context,
  String key,
) {
  final l = context.l10n;
  return switch (key) {
    'consultation' => (
      label: l.earnSvcConsultation,
      icon: Icons.forum_rounded,
      hue: AstroPalette.career,
    ),
    'gift' => (
      label: l.earnSvcGift,
      icon: Icons.card_giftcard_rounded,
      hue: AstroPalette.love,
    ),
    'prediction' => (
      label: l.earnSvcPrediction,
      icon: Icons.auto_awesome_rounded,
      hue: AstroPalette.air,
    ),
    'store' => (
      label: l.earnSvcStore,
      icon: Icons.storefront_rounded,
      hue: AstroPalette.money,
    ),
    'recommendation' => (
      label: l.earnSvcRecommendation,
      icon: Icons.thumb_up_alt_rounded,
      hue: AstroPalette.health,
    ),
    'refund' => (
      label: l.earnSvcRefund,
      icon: Icons.undo_rounded,
      hue: AstroPalette.fire,
    ),
    'fine' => (
      label: l.earnSvcFine,
      icon: Icons.gavel_rounded,
      hue: AstroPalette.fire,
    ),
    _ => (
      label: l.earnSvcBonus,
      icon: Icons.emoji_events_rounded,
      hue: AstroPalette.money,
    ),
  };
}

String _channelName(BuildContext context, String channel) =>
    channel == 'live_call'
    ? context.l10n.earnLiveCall
    : channelStyle(context, channel).label;

/// Where the money came from: one row per service, tap for its items.
class StatementServicesCard extends StatelessWidget {
  const StatementServicesCard({required this.statement, super.key});

  final EarningsStatement statement;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final brand = context.brand;
    final theme = Theme.of(context);
    final s = statement;
    if (s.services.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 18),
        child: Text(
          l.earnNothingYet,
          textAlign: TextAlign.center,
          style: TextStyle(color: brand.inkMuted),
        ),
      );
    }
    return Column(
      children: [
        for (final svc in s.services)
          InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => StatementItemsPage(
                  payoutId: s.payoutId,
                  service: svc.key,
                  currency: s.currency,
                ),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  HueIcon(
                    hue: serviceStyle(context, svc.key).hue,
                    icon: serviceStyle(context, svc.key).icon,
                    size: 34,
                    iconSize: 16,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          serviceStyle(context, svc.key).label,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        Text(
                          svc.channels.isEmpty
                              ? l.earnItemsCount(svc.count)
                              : [
                                  for (final e in svc.channels.entries)
                                    '${_channelName(context, e.key)} ${Money.format(e.value, s.currency)}',
                                ].join(' · '),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: brand.inkMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  // fines and refunds: what they took off, as a minus
                  Text(
                    Money.format(svc.earned, s.currency),
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: svc.earned < 0 ? brand.live : null,
                    ),
                  ),
                  Icon(Icons.chevron_right_rounded, color: brand.inkMuted),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// What was earned in this cycle but is not in its payout yet. Nothing when all
/// of it is.
class StatementNotes extends StatelessWidget {
  const StatementNotes({required this.statement, super.key});

  final EarningsStatement statement;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final brand = context.brand;
    final small = Theme.of(context).textTheme.bodySmall;
    final t = statement.totals;
    if (!statement.isCurrent) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (t.clearing > 0)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text(
              l.earnClearingNote(Money.format(t.clearing, statement.currency)),
              style: small?.copyWith(color: brand.inkMuted),
            ),
          ),
        if (t.onHold > 0)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text(
              l.earnOnHoldNote(Money.format(t.onHold, statement.currency)),
              style: small?.copyWith(color: AstroPalette.money.end),
            ),
          ),
      ],
    );
  }
}

/// Every earning behind a statement for one service, each with its status.
class StatementItemsPage extends StatefulWidget {
  const StatementItemsPage({
    required this.service,
    required this.currency,
    this.payoutId,
    super.key,
  });

  final String? payoutId;
  final String service;
  final String currency;

  @override
  State<StatementItemsPage> createState() => _StatementItemsPageState();
}

class _StatementItemsPageState extends State<StatementItemsPage> {
  late Future<List<StatementItem>> _future = _fetch();

  Future<List<StatementItem>> _fetch() => getIt<EarningsApi>().statementItems(
    payoutId: widget.payoutId,
    service: widget.service,
  );

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return SubPageScaffold(
      title: serviceStyle(context, widget.service).label,
      children: [
        FutureBuilder<List<StatementItem>>(
          future: _future,
          builder: (context, snap) {
            if (snap.connectionState != ConnectionState.done) {
              return const Padding(
                padding: EdgeInsets.all(48),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            if (snap.hasError) {
              return ErrorView(
                message: l.commonLoadFailed,
                onRetry: () => setState(() {
                  _future = _fetch();
                }),
              );
            }
            final rows = snap.data ?? const [];
            if (rows.isEmpty) {
              return Padding(
                padding: const EdgeInsets.all(32),
                child: Center(child: Text(l.earnNothingYet)),
              );
            }
            return Column(
              children: [
                for (final r in rows)
                  _ItemCard(item: r, currency: widget.currency),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _ItemCard extends StatelessWidget {
  const _ItemCard({required this.item, required this.currency});

  final StatementItem item;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final brand = context.brand;
    final theme = Theme.of(context);
    final r = item;
    final when = r.at == null ? '' : shortDate(context, r.at!);
    final sub = [
      when,
      if (r.minutes != null && r.minutes! > 0) l.earnMinutes(r.minutes!),
      if (r.status == StatementStatuses.clearing && r.availableOn != null)
        l.earnClearsOn(shortDate(context, r.availableOn!)),
    ].where((s) => s.isNotEmpty).join(' · ');

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: r.consultationId == null
            ? null
            : () => context.push(Routes.requestDetail(r.consultationId!)),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      r.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                  StatementStatusChip(status: r.status),
                ],
              ),
              if (sub.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 2, bottom: 6),
                  child: Text(
                    sub,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: brand.inkMuted,
                    ),
                  ),
                ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l.detailYouEarned,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                  Text(
                    Money.format(r.earned, currency),
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      color: r.earned < 0 ? brand.live : brand.online,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
