import '../../../core/config/config_repository.dart';
import 'models/recharge_order.dart';
import 'models/auto_recharge.dart';
import 'models/recharge_pack.dart';
import 'models/wallet_balance.dart';
import 'wallet_api.dart';

class WalletRepository {
  WalletRepository({required WalletApi api, required ConfigRepository config})
    : _api = api,
      _config = config;

  final WalletApi _api;
  final ConfigRepository _config;

  /// GST (%) the server last said it adds on top of a recharge. Until it has
  /// been asked, the rate it is in India: better to announce it than to have
  /// the payment screen come up with a higher figure.
  double get gstPercent => _gstPercent;
  double _gstPercent = 18;

  /// The GST on a recharge of [amount]. The server works out the real charge.
  double gstOn(num amount) => (amount * _gstPercent).round() / 100;

  Future<List<WalletBalance>> balances() => _api.balances();

  Future<WalletPacks> packs({String? currency, double? perMinute}) async {
    try {
      final packs = await _api.packs(currency: currency, perMinute: perMinute);
      _gstPercent = packs.gstPercent ?? _gstPercent;
      return packs;
    } catch (_) {
      final min =
          double.tryParse(_config.value.minRecharge.amount)?.round() ?? 100;
      final cur = currency ?? _config.value.minRecharge.currency;
      return WalletPacks(
        currency: cur,
        minRecharge: min.toDouble(),
        packs: perMinute != null && perMinute > 0
            ? RechargePack.forRate(
                perMinute: perMinute,
                minRecharge: min,
                currency: cur,
              )
            : RechargePack.fallback(minRecharge: min, currency: cur),
      );
    }
  }

  Future<TransactionsPage> transactions({String? cursor, String? currency}) =>
      _api.transactions(cursor: cursor, currency: currency);

  Future<AutoRecharge> autoRecharge() => _api.autoRecharge();

  Future<AutoRecharge> setAutoRecharge({
    required num amount,
    required num thresholdAmount,
    num? dailyCap,
    String? currency,
  }) => _api.setAutoRecharge(
    amount: amount,
    thresholdAmount: thresholdAmount,
    dailyCap: dailyCap,
    currency: currency,
  );

  Future<void> disableAutoRecharge() => _api.disableAutoRecharge();

  Future<RechargeOrder> beginAutoRechargeMandate({String? currency}) =>
      _api.beginAutoRechargeMandate(currency: currency);

  Future<AutoRecharge> completeAutoRechargeMandate({
    required String token,
    String? currency,
  }) => _api.completeAutoRechargeMandate(token: token, currency: currency);

  Future<RechargeOrder> createRecharge({
    required num amount,
    String? currency,
    String? offerCode,
  }) => _api.createRecharge(
    amount: amount,
    currency: currency,
    offerCode: offerCode,
  );

  Future<RechargeQuote> quoteRecharge({
    required num amount,
    String? currency,
    String? offerCode,
  }) => _api.quoteRecharge(
    amount: amount,
    currency: currency,
    offerCode: offerCode,
  );

  Future<PaymentStatus> rechargeStatus(String paymentId) =>
      _api.rechargeStatus(paymentId);

  Future<PaymentStatus> verifyRecharge(
    String paymentId, {
    required String razorpayPaymentId,
    required String razorpayOrderId,
    required String razorpaySignature,
  }) => _api.verifyRecharge(
    paymentId,
    razorpayPaymentId: razorpayPaymentId,
    razorpayOrderId: razorpayOrderId,
    razorpaySignature: razorpaySignature,
  );

  Future<PromoResult> redeemPromo({required String code, String? currency}) =>
      _api.redeemPromo(code: code, currency: currency);

  double get minRecharge =>
      double.tryParse(_config.value.minRecharge.amount) ?? 100;
}
