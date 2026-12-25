import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:customr/src/features/astrologers/presentation/view/widgets/detail_skeleton_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/navigation/links.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/util/money.dart';
import '../../../../shared/widgets/app_snack.dart';
import '../../../auth/presentation/bloc/auth/auth_bloc.dart';
import '../../../consultations/presentation/view/book_consultation_sheet.dart';
import '../../../consultations/presentation/view/waitlist_sheets.dart';
import '../../../follows/presentation/cubit/follow_cubit.dart';
import '../../../follows/presentation/widgets/follow_widgets.dart';
import '../../../gifting/data/models/gift.dart';
import '../../../gifting/presentation/view/gift_sheet.dart';
import '../../data/astrologers_repository.dart';
import '../../data/models/astrologer.dart';
import '../channel_availability.dart';
import '../next_online_label.dart';
import 'widgets/astrologer_gallery.dart';
import 'widgets/astrologer_reviews.dart';
import 'widgets/waitlist_banner.dart';

import 'package:talkacharya_ui/talkacharya_ui.dart';

class AstrologerDetailPage extends StatefulWidget {
  const AstrologerDetailPage({
    required this.astrologerId,
    this.autoStart,
    super.key,
  });

  final String astrologerId;

  /// A channel whose booking opens as the profile loads — set when the
  /// customer arrives to take a waitlist turn.
  final String? autoStart;

  @override
  State<AstrologerDetailPage> createState() => _AstrologerDetailPageState();
}

class _AstrologerDetailPageState extends State<AstrologerDetailPage> {
  late Future<Astrologer> _future = _load();

  Future<Astrologer> _load() async {
    final a = await GetIt.I<AstrologersRepository>().detail(
      widget.astrologerId,
    );
    // fresh server truth for every follow control showing this astrologer
    if (GetIt.I.isRegistered<FollowCubit>()) GetIt.I<FollowCubit>().seed([a]);
    final channel = widget.autoStart;
    if (channel != null && !_autoStarted) {
      _autoStarted = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) startConsultation(context, a, channel, turn: true);
      });
    }
    return a;
  }

  bool _autoStarted = false;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: context.brand.canvas,
        body: FutureBuilder<Astrologer>(
          future: _future,
          builder: (context, snap) {
            if (snap.connectionState != ConnectionState.done) {
              return _ChromeOnly(
                title: l.astroProfileTitle,
                child: const Center(child: AstrologerProfileSkeleton()),
              );
            }
            if (snap.hasError || !snap.hasData) {
              return _ChromeOnly(
                title: l.astroProfileTitle,
                child: ErrorView(
                  message: l.astroCouldntLoadOne,
                  onRetry: () => setState(() {
                    _future = _load();
                  }),
                ),
              );
            }
            return _ProfileView(a: snap.data!);
          },
        ),
      ),
    );
  }
}

// --------------------------------------------------------------------------

class _ProfileView extends StatelessWidget {
  const _ProfileView({required this.a});

  final Astrologer a;

  @override
  Widget build(BuildContext context) {
    final sections = <Widget>[
      _StatsCard(a: a),
      if (a.assistantState != 'off') _AssistantCard(a: a),
      if (a.skills.isNotEmpty) _SkillsCard(skills: a.skills),
      if (a.bio.isNotEmpty) _AboutSection(bio: a.bio, languages: a.languages),
      if (a.gallery.isNotEmpty) AstrologerGallery(photos: a.gallery),
      AstrologerReviewsCard(astrologer: a),
      if (a.rates.isNotEmpty) _RatesCard(rates: a.rates, astrologer: a),
      const _TrustRow(),
    ];

    return Scaffold(
      backgroundColor: Colors.transparent,
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: context.brand.cosmicStart,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: _HeaderCtas(a: a),
          ),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          _Header(a: a),
          // Live right now: the way in is the stream (calls there, too).
          if (a.liveStreamId != null)
            SliverToBoxAdapter(child: _LiveNowBanner(a: a)),
          SliverToBoxAdapter(
            child: WaitlistBanner(
              astrologerId: a.id,
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              onStart: (channel) =>
                  startConsultation(context, a, channel, turn: true),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            sliver: SliverList.separated(
              itemCount: sections.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, i) => FadeSlideIn(
                delay: Duration(milliseconds: 40 * i),
                child: sections[i],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- header ------------------------------------------------------------------

class _Header extends StatelessWidget {
  const _Header({required this.a});

  final Astrologer a;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brand = context.brand;
    final l = context.l10n;
    final hue = AstroPalette.forId(a.id);
    final replies = a.responseMinutes;

    return SliverAppBar(
      pinned: true,
      expandedHeight: 260,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      foregroundColor: Colors.white,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      flexibleSpace: LayoutBuilder(
        builder: (context, box) {
          final top = MediaQuery.paddingOf(context).top;
          final toolbarHeight = top + kToolbarHeight;
          final collapsed = box.maxHeight <= toolbarHeight + 24;
          final bgHeight = (box.maxHeight - 42) > toolbarHeight
              ? (box.maxHeight - 42)
              : toolbarHeight;

          return Stack(
            fit: StackFit.expand,
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: bgHeight,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Container(color: brand.cosmicStart),
                    const CosmicBackdrop(),
                    if (a.banner?.isNotEmpty ?? false)
                      _BannerBackdrop(url: a.banner!),
                  ],
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: bgHeight,
                child: FlexibleSpaceBar(
                  collapseMode: CollapseMode.parallax,
                  background: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 56, 20, 54),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Flexible(
                                child: Text(
                                  a.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              if (a.isVerified) ...[
                                const SizedBox(width: 6),
                                Icon(
                                  Icons.verified_rounded,
                                  size: 20,
                                  color: AstroPalette.air.end,
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            a.headline.isNotEmpty
                                ? a.headline
                                : a.skillsLabel.isNotEmpty
                                ? a.skillsLabel
                                : l.astroDefaultSkill,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: Colors.white.withValues(alpha: 0.75),
                              height: 1.35,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Padding(
                            padding: const EdgeInsets.only(left: 84),
                            child: Wrap(
                              alignment: WrapAlignment.center,
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                _GlassPill(
                                  dot: !a.isAvailable
                                      ? Colors.white.withValues(alpha: 0.5)
                                      : a.isBusy
                                      ? const Color(0xFFFBBF24)
                                      : const Color(0xFF4ADE80),
                                  label: !a.isAvailable
                                      ? l.astroOffline
                                      : a.isBusy
                                      ? l.astroInSession
                                      : l.astroOnlineNow,
                                ),
                                if (replies != null)
                                  _GlassPill(
                                    icon: Icons.bolt_rounded,
                                    label: l.astroRepliesIn(
                                      l.commonMinutesShort(replies),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 16,
                child: IgnorePointer(
                  ignoring: collapsed,
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 180),
                    opacity: collapsed ? 0 : 1,
                    child: Hero(
                      tag: 'astrologer_photo_${a.id}',
                      child: _Avatar(
                        name: a.name,
                        url: a.avatar,
                        online: a.isAvailable,
                        hue: hue,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: top + 8,
                right: 12,
                child: IgnorePointer(
                  ignoring: collapsed,
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 180),
                    opacity: collapsed ? 0 : 1,
                    child: FollowGlassButton(
                      astrologerId: a.id,
                      astrologerName: a.name,
                      fallback: followEntryOf(a),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: top,
                left: 56,
                right: 8,
                height: kToolbarHeight,
                child: IgnorePointer(
                  ignoring: !collapsed,
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 180),
                    opacity: collapsed ? 1 : 0,
                    child: Row(
                      children: [
                        if (a.avatar != null && a.avatar!.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: CircleAvatar(
                              radius: 16,
                              backgroundImage: CachedNetworkImageProvider(
                                a.avatar!,
                              ),
                            ),
                          ),
                        Expanded(
                          child: Text(
                            a.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        FollowGlassButton(
                          astrologerId: a.id,
                          astrologerName: a.name,
                          fallback: followEntryOf(a),
                          compact: true,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// The astrologer's cover photo behind the header, with a cosmic-tinted scrim so
/// the white name, pills and CTAs stay readable on any image.
class _BannerBackdrop extends StatelessWidget {
  const _BannerBackdrop({required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    final brand = context.brand;
    return Stack(
      fit: StackFit.expand,
      children: [
        CachedNetworkImage(
          imageUrl: url,
          fit: BoxFit.cover,
          fadeInDuration: const Duration(milliseconds: 250),
          errorWidget: (_, _, _) => const SizedBox.shrink(),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                brand.cosmicStart.withValues(alpha: 0.55),
                brand.cosmicStart.withValues(alpha: 0.35),
                brand.cosmicStart.withValues(alpha: 0.9),
              ],
              stops: const [0, 0.35, 1],
            ),
          ),
        ),
      ],
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({
    required this.name,
    required this.url,
    required this.online,
    required this.hue,
  });

  final String name;
  final String? url;
  final bool online;
  final AstroHue hue;

  @override
  Widget build(BuildContext context) {
    final brand = context.brand;
    final u = url;
    final trimmed = name.trim();
    final initial = Center(
      child: Text(
        trimmed.isEmpty ? '★' : trimmed.characters.first.toUpperCase(),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 32,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: SweepGradient(colors: [hue.start, hue.end, hue.start]),
          ),
          child: Container(
            width: 84,
            height: 84,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: hue.linear(),
              border: Border.all(color: brand.canvas, width: 3.5),
            ),
            clipBehavior: Clip.antiAlias,
            child: (u != null && u.isNotEmpty)
                ? CachedNetworkImage(
                    imageUrl: u,
                    fit: BoxFit.cover,
                    placeholder: (_, _) => initial,
                    errorWidget: (_, _, _) => initial,
                  )
                : initial,
          ),
        ),
        if (online)
          Positioned(
            right: 4,
            bottom: 4,
            child: Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                color: const Color(0xFF4ADE80),
                shape: BoxShape.circle,
                border: Border.all(color: brand.canvas, width: 3),
              ),
            ),
          ),
      ],
    );
  }
}

class _GlassPill extends StatelessWidget {
  const _GlassPill({
    required this.label,
    this.icon,
    this.dot,
    this.darkText = false,
  });

  final String label;
  final IconData? icon;
  final Color? dot;
  final bool darkText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 5, 12, 5),
      decoration: BoxDecoration(
        color: darkText
            ? theme.colorScheme.surfaceContainerHigh
            : Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: darkText
              ? theme.colorScheme.outlineVariant
              : Colors.white.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dot != null)
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
            )
          else if (icon != null)
            Icon(icon, size: 14, color: AstroPalette.money.start),
          const SizedBox(width: 6),
          Text(
            label,
            style: theme.textTheme.labelMedium?.copyWith(
              color: darkText ? theme.colorScheme.onSurface : Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

// --- stats ------------------------------------------------------------------

class _StatsCard extends StatelessWidget {
  const _StatsCard({required this.a});

  final Astrologer a;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final brand = context.brand;

    final all = <(IconData, AstroHue, String, String)>[
      (
        Icons.star_rounded,
        AstroPalette.money,
        a.ratingAvg > 0 ? a.ratingAvg.toStringAsFixed(1) : '—',
        // The average only: how many people rated isn't shown.
        l.astroStatRating,
      ),
      if (a.consultationMinutes > 0)
        (
          Icons.timer_rounded,
          AstroPalette.love,
          _compact(a.consultationMinutes),
          l.astroStatMinutes,
        ),
      if (a.yearsExperience > 0)
        (
          Icons.workspace_premium_rounded,
          AstroPalette.career,
          l.astroYears(a.yearsExperience),
          l.astroStatExperience,
        ),
      if (a.consultationsCount > 0)
        (
          Icons.forum_rounded,
          AstroPalette.love,
          _compact(a.consultationsCount),
          l.astroStatSessions,
        ),
      if ((a.repeatClientRate ?? 0) > 0)
        (
          Icons.favorite_rounded,
          AstroPalette.health,
          '${((a.repeatClientRate ?? 0) * 100).round()}%',
          l.astroStatRepeatClients,
        ),
    ];
    // four cells is the most a small phone fits legibly
    final items = all.take(4).toList();

    return _Card(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) Container(width: 1, height: 40, color: brand.hairline),
            Expanded(
              child: _StatCell(
                icon: items[i].$1,
                hue: items[i].$2,
                value: items[i].$3,
                label: items[i].$4,
              ),
            ),
          ],
        ],
      ),
    );
  }

  static String _compact(int n) {
    if (n >= 100000) return '${(n / 100000).toStringAsFixed(1)}L';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}k';
    return '$n';
  }
}

class _StatCell extends StatelessWidget {
  const _StatCell({
    required this.icon,
    required this.hue,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final AstroHue hue;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: hue.tint(0.13),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 17, color: hue.end),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          maxLines: 1,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(
            label,
            maxLines: 1,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelSmall?.copyWith(
              color: context.brand.inkMuted,
            ),
          ),
        ),
      ],
    );
  }
}

// --- skills ------------------------------------------------------------------

class _SkillsCard extends StatelessWidget {
  const _SkillsCard({required this.skills});

  final List<AstrologerSkill> skills;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionTitle(context.l10n.astroExpertiseTitle),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var i = 0; i < skills.length && i < 8; i++)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AstroPalette.at(i).tint(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AstroPalette.at(i).tint(0.25)),
                  ),
                  child: Text(
                    skills[i].name,
                    style: theme.textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AstroPalette.at(i).end,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

// --- about ------------------------------------------------------------------

class _AboutSection extends StatefulWidget {
  const _AboutSection({required this.bio, required this.languages});

  final String bio;
  final List<AstrologerLanguage> languages;

  @override
  State<_AboutSection> createState() => _AboutSectionState();
}

class _AboutSectionState extends State<_AboutSection> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brand = context.brand;
    final l = context.l10n;
    final long = widget.bio.length > 180;
    final langs = widget.languages
        .map((e) => e.name)
        .where((e) => e.isNotEmpty)
        .toList();

    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionTitle(l.astroAboutTitle),
          const SizedBox(height: 8),
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: Text(
              widget.bio,
              maxLines: (!long || _expanded) ? null : 4,
              overflow: (!long || _expanded)
                  ? TextOverflow.clip
                  : TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
            ),
          ),
          if (long)
            TextButton(
              onPressed: () => setState(() => _expanded = !_expanded),
              style: TextButton.styleFrom(
                foregroundColor: AstroPalette.career.end,
                padding: EdgeInsets.zero,
                minimumSize: const Size(0, 32),
                visualDensity: VisualDensity.compact,
              ),
              child: Text(
                _expanded ? l.astroReadLess : l.astroReadMore,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          if (langs.isNotEmpty) ...[
            const SizedBox(height: 8),
            Container(height: 1, color: brand.hairline),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.translate_rounded, size: 16, color: brand.inkMuted),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l.astroSpeaks(langs.join(', ')),
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: brand.inkMuted,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

// --- rates ------------------------------------------------------------------

class _RatesCard extends StatelessWidget {
  const _RatesCard({required this.rates, required this.astrologer});

  final List<AstrologerRate> rates;
  final Astrologer astrologer;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final brand = context.brand;
    final locale = Localizations.localeOf(context).toLanguageTag();
    // VIDEO-OFF: video calls are switched off for now, so its price is not
    // listed. To bring it back, drop this filter.
    final rates = this.rates.where((r) => r.channel != 'video').toList();
    if (rates.isEmpty) return const SizedBox.shrink();
    final cheapest = rates
        .map((r) => r.perMinute)
        .reduce((a, b) => a < b ? a : b);
    final ordered = _ordered(rates);

    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionTitle(l.astroRatesTitle),
          if (astrologer.introChat case final intro?) ...[
            const SizedBox(height: 8),
            Text(
              'First chat · ${intro.label} · Regular rate afterwards',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ] else if (astrologer.offer case final offer?) ...[
            const SizedBox(height: 8),
            _OfferPill(offer: offer),
          ],
          const SizedBox(height: 4),
          for (var i = 0; i < ordered.length; i++) ...[
            if (i > 0) Container(height: 1, color: brand.hairline),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: _closed(ordered[i])
                          ? brand.hairline.withValues(alpha: 0.6)
                          : _hue(ordered[i].channel).tint(0.13),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      _channelIcon(ordered[i].channel),
                      size: 18,
                      color: _closed(ordered[i])
                          ? brand.inkMuted
                          : _hue(ordered[i].channel).end,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _channelLabel(l, ordered[i].channel),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: _closed(ordered[i]) ? brand.inkMuted : null,
                          ),
                        ),
                        // Off, or off until a time: said here, beside the price,
                        // rather than left for a tap to discover.
                        if (_closed(ordered[i]))
                          Row(
                            children: [
                              Icon(
                                astrologer.stateOf(ordered[i].channel) ==
                                        ChannelState.backLater
                                    ? Icons.schedule_rounded
                                    : Icons.do_not_disturb_on_rounded,
                                size: 13,
                                color: AstroPalette.fire.end,
                              ),
                              const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  astrologer.stateOf(ordered[i].channel) ==
                                          ChannelState.backLater
                                      ? l.astroBackWhen(
                                          nextOnlineWhen(
                                            context,
                                            astrologer.nextOnlineFor(
                                              ordered[i].channel,
                                            )!,
                                          ),
                                        )
                                      : l.astroOffNow,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: AstroPalette.fire.end,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                  if (ordered[i].perMinute == cheapest &&
                      rates.length > 1 &&
                      !_closed(ordered[i]))
                    Flexible(
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AstroPalette.health.tint(0.13),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          l.astroSortRecommended,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: AstroPalette.health.end,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (astrologer.offerPercentFor(ordered[i].channel) > 0)
                        Text(
                          Money.format(
                            ordered[i].perMinute,
                            ordered[i].currency,
                            locale: locale,
                          ),
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: brand.inkMuted,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      Text(
                        l.astroPerMinute(
                          Money.format(
                            astrologer.priceFor(ordered[i]),
                            ordered[i].currency,
                            locale: locale,
                          ),
                        ),
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// Whether the astrologer is not taking this channel now, and says when
  /// it is back or that it is off (see [Astrologer.showsClosed]).
  bool _closed(AstrologerRate rate) => astrologer.showsClosed(rate.channel);

  static List<AstrologerRate> _ordered(List<AstrologerRate> rates) {
    const order = {'chat': 0, 'voice': 1, 'video': 2};
    return [
      ...rates,
    ]..sort((a, b) => (order[a.channel] ?? 9).compareTo(order[b.channel] ?? 9));
  }

  static AstroHue _hue(String c) => switch (c) {
    'chat' => AstroPalette.career,
    'voice' => AstroPalette.health,
    'video' => AstroPalette.love,
    _ => AstroPalette.money,
  };

  static IconData _channelIcon(String c) => switch (c) {
    'chat' => Icons.chat_bubble_rounded,
    'voice' => Icons.phone_in_talk_rounded,
    'video' => Icons.videocam_rounded,
    _ => Icons.bolt_rounded,
  };

  static String _channelLabel(AppLocalizations l, String c) => switch (c) {
    'chat' => l.channelChat,
    'voice' => l.channelVoice,
    'video' => l.channelVideo,
    _ => c,
  };
}

// --- trust + shared -------------------------------------------------------

/// The astrologer's running offer, above their rates: how much off, for
/// whom, and until when.
class _OfferPill extends StatelessWidget {
  const _OfferPill({required this.offer});

  final AstrologerOffer offer;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final ends = offer.endsAt;
    final details = [
      if (offer.audience == 'new') l.astroOfferNew,
      if (ends != null)
        l.astroOfferEnds(
          MaterialLocalizations.of(context).formatShortDate(ends.toLocal()),
          TimeOfDay.fromDateTime(ends.toLocal()).format(context),
        ),
    ].join(' · ');
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AstroPalette.fire.tint(0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            Icons.local_offer_rounded,
            size: 18,
            color: AstroPalette.fire.end,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.astroOfferBadge(offer.percentOff),
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: AstroPalette.fire.end,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (details.isNotEmpty)
                  Text(details, style: theme.textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TrustRow extends StatelessWidget {
  const _TrustRow();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          Icon(
            Icons.verified_user_rounded,
            size: 16,
            color: AstroPalette.health.end,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              context.l10n.astroTrustLine,
              style: theme.textTheme.labelSmall?.copyWith(
                color: context.brand.inkMuted,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A free, text-only line to the astrologer, outside a consultation. It opens
/// after the customer's first consultation with them; until then the card says
/// so, and how to get there.
class _AssistantCard extends StatelessWidget {
  const _AssistantCard({required this.a});

  final Astrologer a;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final brand = context.brand;
    final locked = a.assistantState == 'locked';
    final thread = a.assistantThread;
    return Pressable(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            if (locked) {
              AppSnack.showTop(
                context,
                l.assistantLockedSnack(a.name),
                type: SnackType.info,
              );
            } else {
              context.push(
                thread != null
                    ? Routes.assistantRoom(thread)
                    : Routes.assistantWith(a.id),
              );
            }
          },
          child: _Card(
            child: Row(
              children: [
                HueIcon(
                  hue: locked ? AstroPalette.air : AstroPalette.career,
                  icon: locked ? Icons.lock_rounded : Icons.forum_rounded,
                  size: 44,
                  iconSize: 22,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              locked
                                  ? l.assistantLockedTitle
                                  : l.assistantCardTitle,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 1,
                            ),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: BrandColors.goldGradient,
                              ),
                              borderRadius: BorderRadius.circular(99),
                            ),
                            child: Text(
                              l.assistantFree,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: const Color(0xFF3A1703),
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        locked
                            ? l.assistantLockedBody(a.name)
                            : l.assistantCardBody(a.name),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: brand.inkMuted,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(Icons.chevron_right_rounded, color: brand.inkMuted),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child, this.padding});

  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding ?? const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.brand.hairline),
      ),
      child: child,
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(
        context,
      ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
    );
  }
}

// --- actions -------------------------------------------------------------

/// Book [channel] with [a] — or, when that is not possible right now, say
/// why in terms the customer can act on. Also the discovery list's button.
///
/// [turn] is a waitlist turn being taken: the astrologer is free for this
/// customer even if the page still remembers them as busy.
void startConsultation(
  BuildContext context,
  Astrologer a,
  String channel, {
  bool turn = false,
}) {
  if (!ensureSignedIn(returnTo: Routes.astrologer(a.id))) return;
  final l = context.l10n;
  final rate = a.rateFor(channel);
  if (rate == null || !a.isAvailable) {
    AppSnack.showTop(context, switch (channel) {
      'voice' => l.callUnavailable,
      'video' => l.callVideoUnavailable,
      _ => l.astroNotifyWhenOnline,
    }, type: SnackType.info);
    return;
  }
  if (explainClosedChannel(context, a, channel)) return;
  if (a.isBusy && !turn) {
    unawaited(_joinWaitlist(context, a, channel: channel));
    return;
  }
  showBookConsultationSheet(
    context,
    astrologerId: a.id,
    astrologerName: a.name,
    ratePerMinute: a.priceFor(rate),
    offerPercent: a.offerPercentFor(channel),
    intro: channel == 'chat' ? a.introChat : null,
    currency: rate.currency,
    channel: channel,
  );
}

/// Offer a place in [a]'s waitlist, for any kind of consultation they take.
Future<void> _joinWaitlist(
  BuildContext context,
  Astrologer a, {
  String? channel,
}) {
  if (!ensureSignedIn(returnTo: Routes.astrologer(a.id))) {
    return Future<void>.value();
  }
  final l = context.l10n;
  final locale = Localizations.localeOf(context).toLanguageTag();
  return showJoinWaitlistSheet(
    context,
    astrologerId: a.id,
    astrologerName: a.name,
    avatar: a.avatar,
    waiting: a.queueWaiting,
    initialChannel: channel,
    channels: [
      for (final c in a.openChannels)
        (
          channel: c,
          priceLabel: l.astroPerMinute(
            Money.format(
              a.priceFor(a.rateFor(c)!),
              a.rateFor(c)!.currency,
              locale: locale,
            ),
          ),
        ),
    ],
  );
}

void _sendGift(BuildContext context, Astrologer a) {
  if (!ensureSignedIn(returnTo: Routes.astrologer(a.id))) return;
  showGiftSheet(
    context,
    target: ProfileGiftTarget(
      astrologerId: a.id,
      astrologerName: a.name,
      currency: context.read<AuthBloc>().state.user?.preferredCurrency ?? 'INR',
    ),
  );
}

/// The header's buttons. The gold one leads with whatever the astrologer is
/// taking right now — chat when it is on, otherwise a call or video — so the
/// obvious tap always works; the other ways sit beside it as glass buttons,
/// dimmed when they are switched off.
class _HeaderCtas extends StatelessWidget {
  const _HeaderCtas({required this.a});

  final Astrologer a;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final following =
        watchFollow(context, a.id, followEntryOf(a))?.following ?? false;
    final lead = a.isAvailable ? a.openChannels.firstOrNull : null;
    final leadRate = lead == null ? null : a.rateFor(lead);
    final back = a.soonestBack;

    final String label;
    final IconData icon;
    final VoidCallback? onTap;
    if (!a.isAvailable) {
      // Offline: "Notify me when online" = follow (online pushes).
      label = following ? l.followNotifyingWhenOnline : l.astroNotifyWhenOnline;
      icon = following
          ? Icons.notifications_active_rounded
          : Icons.notifications_none_rounded;
      onTap = () => toggleFollow(
        context,
        astrologerId: a.id,
        astrologerName: a.name,
        fallback: followEntryOf(a),
      );
    } else if (a.isQueueable) {
      // With someone: the way in is a place in line.
      final wait = waitLine(context, a);
      label = wait != null
          ? '${l.waitlistJoin} · $wait'
          : a.queueWaiting > 0
          ? '${l.waitlistJoin} · ${l.waitlistWaitingCount(a.queueWaiting)}'
          : l.waitlistJoin;
      icon = Icons.hourglass_top_rounded;
      onTap = () => _joinWaitlist(context, a);
    } else if (lead != null && leadRate != null) {
      final price = Money.format(
        a.priceFor(leadRate),
        leadRate.currency,
        locale: locale,
      );
      label = lead == 'chat' && a.introChat != null
          ? '${channelVerb(l, lead)} · ${a.introChat!.label}'
          : '${channelVerb(l, lead)} · ${l.astroPerMinute(price)}';
      icon = channelIcon(lead);
      onTap = () => startConsultation(context, a, lead);
    } else {
      // Online, but with every way of consulting switched off.
      label = back != null
          ? l.astroBackWhen(nextOnlineWhen(context, back))
          : l.astroNoChannelNow;
      icon = Icons.schedule_rounded;
      onTap = () => explainClosedChannel(
        context,
        a,
        kConsultChannels.firstWhere(
          (c) => a.rateFor(c) != null,
          orElse: () => 'chat',
        ),
      );
    }

    return Row(
      children: [
        Expanded(
          child: _PrimaryCta(
            label: label,
            icon: icon,
            enabled: lead != null,
            onTap: onTap,
          ),
        ),
        for (final c in kConsultChannels)
          if (c != lead && a.rateFor(c) != null) ...[
            const SizedBox(width: 8),
            _GlassAction(
              icon: channelIcon(c),
              color: channelHue(c).start,
              tooltip: channelClosedLine(context, a, c) ?? channelLabel(l, c),
              closed: a.showsClosed(c),
              waiting: a.stateOf(c) == ChannelState.backLater,
              onTap: () => startConsultation(context, a, c),
            ),
          ],
        const SizedBox(width: 8),
        _GlassAction(
          icon: Icons.card_giftcard_rounded,
          color: BrandColors.goldGradient[1],
          tooltip: l.giftAction,
          onTap: () => _sendGift(context, a),
        ),
      ],
    );
  }
}

class _PrimaryCta extends StatelessWidget {
  const _PrimaryCta({
    required this.label,
    required this.icon,
    required this.enabled,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool enabled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const dark = Color(0xFF3A1703);
    final fg = enabled ? dark : Colors.white.withValues(alpha: 0.85);
    return Pressable(
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          boxShadow: enabled
              ? [
                  BoxShadow(
                    color: BrandColors.goldGradient.last.withValues(
                      alpha: 0.45,
                    ),
                    blurRadius: 16,
                    offset: const Offset(0, 5),
                  ),
                ]
              : null,
        ),
        child: Material(
          borderRadius: BorderRadius.circular(14),
          clipBehavior: Clip.antiAlias,
          color: Colors.transparent,
          child: Ink(
            height: 48,
            decoration: BoxDecoration(
              gradient: enabled
                  ? const LinearGradient(colors: BrandColors.goldGradient)
                  : null,
              color: enabled ? null : Colors.white.withValues(alpha: 0.12),
              border: enabled
                  ? null
                  : Border.all(color: Colors.white.withValues(alpha: 0.3)),
              borderRadius: BorderRadius.circular(14),
            ),
            child: InkWell(
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(icon, size: 19, color: fg),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: fg,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Square glass button for the dark header.
class _GlassAction extends StatelessWidget {
  const _GlassAction({
    required this.icon,
    required this.color,
    required this.tooltip,
    required this.onTap,
    this.closed = false,
    this.waiting = false,
  });

  final IconData icon;
  final Color color;
  final String tooltip;
  final VoidCallback onTap;

  /// The astrologer is not taking this right now: drawn quiet. Still
  /// tappable — the tap says why, and what is open instead.
  final bool closed;

  /// Closed until a time they gave: a small clock marks it.
  final bool waiting;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Pressable(
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Material(
              color: Colors.white.withValues(alpha: closed ? 0.06 : 0.12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(
                  color: Colors.white.withValues(alpha: closed ? 0.14 : 0.28),
                ),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: onTap,
                child: SizedBox(
                  width: 48,
                  height: 48,
                  child: Icon(
                    icon,
                    color: closed
                        ? Colors.white.withValues(alpha: 0.38)
                        : color,
                    size: 22,
                  ),
                ),
              ),
            ),
            if (closed)
              Positioned(
                right: -3,
                top: -3,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: context.brand.cosmicStart,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Icon(
                    waiting ? Icons.schedule_rounded : Icons.block_rounded,
                    size: 11,
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Compact icon action in the collapsed toolbar.
class _BarAction extends StatelessWidget {
  const _BarAction({
    required this.icon,
    required this.tooltip,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: tooltip,
      onPressed: onTap,
      icon: Icon(icon, size: 21, color: color),
      style: IconButton.styleFrom(
        backgroundColor: Colors.white.withValues(alpha: 0.1),
        minimumSize: const Size(38, 38),
        padding: EdgeInsets.zero,
      ),
    );
  }
}

// --- loading / error chrome --------------------------------------------

/// Cosmic app bar + body, used while the profile loads or when it failed.
class _ChromeOnly extends StatelessWidget {
  const _ChromeOnly({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final brand = context.brand;
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          backgroundColor: brand.cosmicStart,
          foregroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          systemOverlayStyle: SystemUiOverlayStyle.light,
          flexibleSpace: const CosmicBackdrop(),
          title: Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(color: Colors.white),
          ),
        ),
        SliverFillRemaining(hasScrollBody: false, child: child),
      ],
    );
  }
}

/// "{name} is live! — Join now": while they are on air, the stream is where
/// they are, and requests from here wait in their waitlist until it ends.
class _LiveNowBanner extends StatelessWidget {
  const _LiveNowBanner({required this.a});

  final Astrologer a;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final id = a.liveStreamId!;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Material(
        borderRadius: BorderRadius.circular(18),
        clipBehavior: Clip.antiAlias,
        child: Ink(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFFB02E), Color(0xFFF0541E)],
            ),
          ),
          child: InkWell(
            onTap: () => context.push(Routes.liveRoom(id)),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 10, 10),
              child: Row(
                children: [
                  const Icon(Icons.sensors_rounded, color: Colors.white),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      l.astroLiveNow(a.name),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      l.astroLiveJoin,
                      style: const TextStyle(
                        color: Color(0xFFF0541E),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
