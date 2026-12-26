import 'dart:async';
import 'dart:math' as math;

import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/network/friendly_error.dart';
import '../../../../core/payments/razorpay_service.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/util/money.dart';
import '../../../auth/presentation/bloc/auth/auth_bloc.dart';
import '../../data/models/recharge_pack.dart';
import '../../data/wallet_repository.dart';
import '../cubit/recharge_cubit.dart';
import '../cubit/wallet_cubit.dart';
import 'widgets/pack_grid.dart';
import '../../../../core/utils/haptic_service.dart';

import 'package:talkacharya_ui/talkacharya_ui.dart';

/// The astrologer the money is for: the amounts are then minutes of their time.
class RechargeFor {
  const RechargeFor({required this.name, required this.perMinute});
  final String name;
  final double perMinute;
}

/// Opens the recharge bottom sheet. Completes when it closes: true when a
/// payment went through.
///
/// Pass [forAstrologer] wherever the customer is talking to, or about to talk
/// to, someone. [offerCode] applies a code from the start; [note] is a line
/// saying why the sheet opened.
Future<bool> showRechargeSheet(
  BuildContext context, {
  int? initialAmount,
  RechargeFor? forAstrologer,
  String? offerCode,
  String? note,
}) async {
  final walletCubit = context.read<WalletCubit>();
  var paid = false;
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    isDismissible: true,
    showDragHandle: true,
    useSafeArea: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (_) => MultiBlocProvider(
      providers: [
        BlocProvider.value(value: walletCubit),
        BlocProvider(
          create: (_) => RechargeCubit(
            repo: getIt<WalletRepository>(),
            razorpay: getIt<RazorpayService>(),
            wallet: walletCubit,
          ),
        ),
      ],
      child: _RechargeSheet(
        initialAmount: initialAmount,
        forAstrologer: forAstrologer,
        offerCode: offerCode,
        note: note,
        onPaid: () => paid = true,
      ),
    ),
  );
  return paid;
}

class _RechargeSheet extends StatefulWidget {
  const _RechargeSheet({
    required this.onPaid,
    this.initialAmount,
    this.forAstrologer,
    this.offerCode,
    this.note,
  });
  final int? initialAmount;
  final RechargeFor? forAstrologer;
  final String? offerCode;
  final String? note;
  final VoidCallback onPaid;

  @override
  State<_RechargeSheet> createState() => _RechargeSheetState();
}

class _RechargeSheetState extends State<_RechargeSheet> {
  late final TextEditingController _amount = TextEditingController(
    text: widget.initialAmount?.toString() ?? '',
  );
  final _codeField = TextEditingController();
  final _confetti = ConfettiController(duration: const Duration(seconds: 1));

  WalletRepository get _repo => getIt<WalletRepository>();

  List<RechargePack> _packs = const [];
  bool _loadingPacks = false;

  /// null: the best running offer. '': the customer took it off. Else a code.
  late String? _code = widget.offerCode;
  bool _codeOpen = false;
  String? _codeError;

  /// What the current amount adds. Null while it is being asked.
  RechargeQuote? _quote;
  Timer? _debounce;
  int _asked = 0;

  double? get _perMinute {
    final rate = widget.forAstrologer?.perMinute ?? 0;
    return rate > 0 ? rate : null;
  }

  @override
  void initState() {
    super.initState();
    // The wallet's own packs are at hand; an astrologer's have to be asked for.
    if (_perMinute == null) {
      _packs = context.read<WalletCubit>().state.packs.value?.packs ?? const [];
      _preselect();
    }
    _loadPacks();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _amount.dispose();
    _codeField.dispose();
    _confetti.dispose();
    super.dispose();
  }

  int get _value => int.tryParse(_amount.text.trim()) ?? 0;

  String get _currency =>
      context.read<AuthBloc>().state.user?.preferredCurrency ?? 'INR';

  String _money(num v) => Money.format(
    v,
    _currency,
    locale: Localizations.localeOf(context).toLanguageTag(),
  );

  /// 18.0 → "18", 12.5 → "12.5".
  static String _percent(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : '$v';

  Future<void> _loadPacks() async {
    _loadingPacks = _packs.isEmpty;
    final packs = await _repo.packs(perMinute: _perMinute);
    if (!mounted) return;
    setState(() {
      _packs = packs.packs;
      _loadingPacks = false;
      _preselect();
    });
  }

  /// Something sensible is chosen from the start; what the customer has typed
  /// or picked since is left alone.
  void _preselect() {
    if (_amount.text.isEmpty && _packs.isNotEmpty) {
      final pack = _packs.firstWhere(
        (p) => p.recommended,
        orElse: () => _packs.first,
      );
      _amount.text = '${pack.amount}';
    }
    _requote();
  }

  void _pick(RechargePack pack) {
    FocusScope.of(context).unfocus();
    HapticService.selection();
    setState(() {
      _amount.text = '${pack.amount}';
      _requote();
    });
  }

  /// Works out what the amount adds: from the pack when it is one, else from
  /// the server. Call inside `setState`.
  void _requote() {
    _debounce?.cancel();
    final asked = ++_asked;
    final value = _value;
    final code = _code;
    if (value <= 0 || code == '') {
      _quote = RechargeQuote(amount: value.toDouble());
      return;
    }
    if (code == null) {
      for (final p in _packs) {
        if (p.amount == value) {
          _quote = RechargeQuote(
            amount: value.toDouble(),
            bonus: p.bonus.toDouble(),
            offerCode: p.offerCode,
          );
          return;
        }
      }
    }
    _quote = null;
    _debounce = Timer(const Duration(milliseconds: 350), () async {
      RechargeQuote? quote;
      Object? error;
      try {
        quote = await _repo.quoteRecharge(amount: value, offerCode: code);
      } catch (e) {
        error = e;
      }
      // the amount or the code moved on while this was being asked
      if (!mounted || asked != _asked) return;
      setState(() {
        if (quote != null) {
          _quote = quote;
        } else if (code != null) {
          // the code doesn't work here: say why, and fall back to the offer
          _codeError = friendlyError(error!);
          _codeOpen = true;
          _codeField.text = code;
          _code = null;
          _requote();
        } else {
          _quote = RechargeQuote(amount: value.toDouble());
        }
      });
    });
  }

  void _applyCode() {
    final code = _codeField.text.trim();
    if (code.isEmpty) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _codeError = null;
      _codeOpen = false;
      _code = code;
      _requote();
    });
  }

  void _setOffer({required bool on}) => setState(() {
    _code = on ? null : '';
    _codeError = null;
    _codeField.clear();
    _requote();
  });

  void _pay() {
    final l = context.l10n;
    final min = _repo.minRecharge.round();
    if (_value < min) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l.rechargeMinAmount(_money(min)))));
      return;
    }
    FocusScope.of(context).unfocus();
    final user = context.read<AuthBloc>().state.user;
    context.read<RechargeCubit>().start(
      amount: _value,
      currency: _currency,
      appName: l.appName,
      description: l.rechargeChooseAmount,
      contact: user?.phone,
      email: user?.email.isNotEmpty == true ? user?.email : null,
      offerCode: _code,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RechargeCubit, RechargeState>(
      listener: (context, state) {
        if (state.status == RechargeStatus.success) {
          widget.onPaid();
          HapticService.medium();
          _confetti.play();
        } else if (state.status == RechargeStatus.failed && !state.cancelled) {
          HapticService.heavy();
        }
      },
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
            top: 4,
          ),
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 260),
                switchInCurve: Curves.easeOut,
                child: _body(context, state),
              ),
              ConfettiWidget(
                confettiController: _confetti,
                blastDirection: math.pi / 2,
                blastDirectionality: BlastDirectionality.explosive,
                emissionFrequency: 0.05,
                numberOfParticles: 14,
                maxBlastForce: 14,
                minBlastForce: 6,
                gravity: 0.25,
                colors: const [
                  Color(0xFFEA6A1E),
                  Color(0xFFF2A93B),
                  Color(0xFF2E9E4F),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _body(BuildContext context, RechargeState state) {
    return switch (state.status) {
      RechargeStatus.idle => _picker(context),
      RechargeStatus.creatingOrder || RechargeStatus.checkout => _pending(
        context,
        context.l10n.rechargeOpeningCheckout,
      ),
      RechargeStatus.confirming => _pending(
        context,
        context.l10n.rechargeConfirming,
      ),
      RechargeStatus.success => _success(context, state),
      RechargeStatus.failed => _failed(context, state),
    };
  }

  Widget _picker(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final brand = context.brand;
    final value = _value;
    final gst = _repo.gstOn(value);
    final target = widget.forAstrologer;
    final balance = context
        .watch<WalletCubit>()
        .state
        .primaryFor(_currency)
        ?.spendable;

    return Column(
      key: const ValueKey('picker'),
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l.rechargeChooseAmount,
                style: theme.textTheme.titleLarge,
              ),
            ),
            if (balance != null) _BalancePill(_money(balance)),
          ],
        ),
        if (target != null && _perMinute != null) ...[
          const SizedBox(height: 4),
          Text(
            l.rechargeForAstrologer(target.name, _money(target.perMinute)),
            style: theme.textTheme.bodyMedium?.copyWith(color: brand.inkMuted),
          ),
        ],
        const SizedBox(height: 14),
        Flexible(
          child: SingleChildScrollView(
            // room for the badge that sits on a card's top edge
            padding: const EdgeInsets.only(top: 10, bottom: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (widget.note != null) ...[
                  _Note(widget.note!),
                  const SizedBox(height: 20),
                ],
                if (_loadingPacks)
                  const _PacksSkeleton()
                else
                  PackGrid(packs: _packs, selected: value, onPick: _pick),
                const SizedBox(height: 18),
                TextField(
                  controller: _amount,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(6),
                  ],
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                  decoration: InputDecoration(
                    labelText: l.rechargeOtherAmount,
                    prefixText: '${Money.symbol(_currency)} ',
                  ),
                  onChanged: (_) => setState(_requote),
                ),
                const SizedBox(height: 14),
                _offer(context),
                if (value > 0) ...[
                  const SizedBox(height: 16),
                  _Summary(
                    amount: _money(value),
                    gst: gst > 0 ? _money(gst) : null,
                    gstPercent: _percent(_repo.gstPercent),
                    pay: _money(value + gst),
                    extra: (_quote?.bonus ?? 0) > 0
                        ? _money(_quote!.bonus)
                        : null,
                    total: _quote == null
                        ? null
                        : _money(value + _quote!.bonus),
                    minutes: _perMinute == null || _quote == null
                        ? null
                        : ((value + _quote!.bonus) / _perMinute!).floor(),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        FilledButton(
          onPressed: value > 0 ? _pay : null,
          child: Text(
            value > 0
                ? l.rechargePayAmount(_money(value + gst))
                : l.walletAddMoney,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.lock_rounded,
              size: 12,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: 5),
            Flexible(
              child: Text(
                l.walletSecuredBy,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// The offer on this amount with a way to take it off, or a place for a code.
  Widget _offer(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final brand = context.brand;
    final quote = _quote;

    if (quote != null && quote.bonus > 0) {
      return Container(
        padding: const EdgeInsets.fromLTRB(14, 10, 4, 10),
        decoration: BoxDecoration(
          color: brand.online.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: brand.online.withValues(alpha: 0.35)),
        ),
        child: Row(
          children: [
            Icon(Icons.local_offer_rounded, size: 20, color: brand.online),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.rechargeOfferApplied(_money(quote.bonus)),
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: brand.online,
                    ),
                  ),
                  if (quote.offerCode != null)
                    Text(
                      l.rechargeOfferCode(quote.offerCode!),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: brand.inkMuted,
                      ),
                    ),
                ],
              ),
            ),
            IconButton(
              tooltip: l.rechargeOfferRemove,
              icon: Icon(Icons.close_rounded, color: brand.inkMuted),
              onPressed: () => _setOffer(on: false),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_codeOpen)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextField(
                  controller: _codeField,
                  textCapitalization: TextCapitalization.characters,
                  decoration: InputDecoration(
                    hintText: l.walletCouponHint,
                    isDense: true,
                    errorText: _codeError,
                    errorMaxLines: 3,
                  ),
                  onSubmitted: (_) => _applyCode(),
                ),
              ),
              TextButton(onPressed: _applyCode, child: Text(l.commonApply)),
            ],
          )
        else
          TextButton.icon(
            onPressed: () => setState(() => _codeOpen = true),
            icon: const Icon(Icons.confirmation_number_outlined, size: 18),
            label: Text(l.walletHaveCoupon),
          ),
        if (_code == '')
          TextButton.icon(
            onPressed: () => _setOffer(on: true),
            icon: const Icon(Icons.local_offer_outlined, size: 18),
            label: Text(l.rechargeOfferPutBack),
          ),
      ],
    );
  }

  Widget _pending(BuildContext context, String message) {
    return Padding(
      key: ValueKey('pending$message'),
      padding: const EdgeInsets.symmetric(vertical: 44),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 20),
          Text(
            message,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _success(BuildContext context, RechargeState state) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    return Padding(
      key: const ValueKey('success'),
      padding: const EdgeInsets.only(top: 20, bottom: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: const Duration(milliseconds: 420),
            curve: Curves.elasticOut,
            builder: (context, t, child) =>
                Transform.scale(scale: t.clamp(0.0, 1.2), child: child),
            child: Container(
              width: 60,
              height: 60,
              decoration: const BoxDecoration(
                color: Color(0xFFE4F0E7),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_rounded,
                color: Color(0xFF2E7D46),
                size: 30,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l.rechargeSuccessTitle(
              Money.format(
                (state.amount ?? 0) + state.bonus,
                state.currency,
                locale: locale,
              ),
            ),
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 4),
          if (state.bonus > 0) ...[
            Text(
              l.rechargeSuccessExtra(
                Money.format(state.bonus, state.currency, locale: locale),
              ),
              style: theme.textTheme.titleSmall?.copyWith(
                color: context.brand.online,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
          ],
          Text(
            state.pendingWebhook || state.newBalance == null
                ? l.rechargeCreditedSoon
                : l.rechargeNewBalance(
                    Money.format(
                      state.newBalance!,
                      state.currency,
                      locale: locale,
                    ),
                  ),
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 22),
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l.commonDone),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.push(Routes.walletTransactions);
            },
            child: Text(l.rechargeViewTransaction),
          ),
        ],
      ),
    );
  }

  Widget _failed(BuildContext context, RechargeState state) {
    final l = context.l10n;
    final theme = Theme.of(context);
    return Padding(
      key: const ValueKey('failed'),
      padding: const EdgeInsets.only(top: 20, bottom: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: context.brand.live.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.close_rounded,
              color: context.brand.live,
              size: 30,
            ),
          ),
          const SizedBox(height: 16),
          Text(l.rechargeFailedTitle, style: theme.textTheme.titleMedium),
          const SizedBox(height: 6),
          Text(
            l.rechargeNotCharged,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          if (state.message != null && state.message!.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              state.message!,
              textAlign: TextAlign.center,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
          const SizedBox(height: 22),
          FilledButton(onPressed: _pay, child: Text(l.rechargeTryAgain)),
          TextButton(
            onPressed: () => context.read<RechargeCubit>().reset(),
            child: Text(l.rechargeChangeAmount),
          ),
        ],
      ),
    );
  }
}

class _BalancePill extends StatelessWidget {
  const _BalancePill(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    final brand = context.brand;
    return Semantics(
      label: '${context.l10n.walletAvailableBalance}: $text',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: brand.tint,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.account_balance_wallet_rounded,
              size: 16,
              color: brand.onTint,
            ),
            const SizedBox(width: 6),
            Text(
              text,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: brand.onTint,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Note extends StatelessWidget {
  const _Note(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    final brand = context.brand;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: brand.tint,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        text,
        style: Theme.of(
          context,
        ).textTheme.bodySmall?.copyWith(color: brand.onTint, height: 1.35),
      ),
    );
  }
}

class _PacksSkeleton extends StatelessWidget {
  const _PacksSkeleton();

  @override
  Widget build(BuildContext context) => AppShimmer(
    child: Column(
      children: [
        for (var row = 0; row < 2; row++)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                for (var i = 0; i < 3; i++) ...[
                  if (i > 0) const SizedBox(width: 10),
                  const Expanded(child: SkeletonBox(height: 78, radius: 16)),
                ],
              ],
            ),
          ),
      ],
    ),
  );
}

/// What is paid with the GST on it, what comes on top, and what lands in the
/// wallet.
class _Summary extends StatelessWidget {
  const _Summary({
    required this.amount,
    required this.gst,
    required this.gstPercent,
    required this.pay,
    required this.extra,
    required this.total,
    required this.minutes,
  });

  final String amount;
  final String? gst;
  final String gstPercent;
  final String pay;
  final String? extra;

  /// Null while the extra is being worked out.
  final String? total;
  final int? minutes;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final brand = context.brand;

    Widget row(String label, String value, {Color? color, bool bold = false}) =>
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: bold ? null : brand.inkMuted,
                    fontWeight: bold ? FontWeight.w700 : null,
                  ),
                ),
              ),
              Text(
                value,
                style:
                    (bold
                            ? theme.textTheme.titleMedium
                            : theme.textTheme.bodyMedium)
                        ?.copyWith(fontWeight: FontWeight.w800, color: color),
              ),
            ],
          ),
        );

    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: brand.hairline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l.rechargeSummary,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          if (gst != null) ...[
            row(l.rechargeAmountLabel, amount),
            row(l.rechargeGstLine(gstPercent), '+$gst'),
          ],
          row(l.rechargeYouPay, pay, bold: gst != null),
          if (gst != null) Divider(height: 14, color: brand.hairline),
          if (extra != null)
            row(l.rechargeExtraLine, '+$extra', color: brand.online),
          if (gst == null) Divider(height: 14, color: brand.hairline),
          row(l.rechargeInWallet, total ?? '…', bold: true),
          if (minutes != null && minutes! > 0)
            Text(
              l.rechargeMinutes(minutes!),
              textAlign: TextAlign.end,
              style: theme.textTheme.bodySmall?.copyWith(color: brand.inkMuted),
            ),
          if (extra != null) ...[
            const SizedBox(height: 6),
            Text(
              l.rechargeExtraTerms,
              style: theme.textTheme.bodySmall?.copyWith(color: brand.inkMuted),
            ),
          ],
        ],
      ),
    );
  }
}
