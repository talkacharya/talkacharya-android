// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get navHome => 'होम';

  @override
  String get navRequests => 'अनुरोध';

  @override
  String get navEarnings => 'कमाई';

  @override
  String get navChats => 'चैट';

  @override
  String get navProfile => 'प्रोफ़ाइल';

  @override
  String get commonOffline => 'आप ऑफ़लाइन हैं';

  @override
  String get commonRetry => 'फिर से कोशिश करें';

  @override
  String get commonSeeAll => 'सभी देखें';

  @override
  String get commonNotifications => 'सूचनाएँ';

  @override
  String get dashGreeting => 'नमस्ते,';

  @override
  String get presenceOnline => 'आप ऑनलाइन हैं';

  @override
  String get presenceBusy => 'आप सत्र में हैं';

  @override
  String get presenceAway => 'आप दूर हैं';

  @override
  String get presenceOffline => 'आप ऑफ़लाइन हैं';

  @override
  String get presenceOnlineHint => 'ग्राहक अभी आपसे जुड़ सकते हैं';

  @override
  String get presenceOfflineHint => 'अनुरोध पाने के लिए ऑनलाइन हों';

  @override
  String get presenceAllWaitingHint =>
      'चैट और कॉल अपने अगले ऑनलाइन समय तक बंद हैं';

  @override
  String presenceFollowersHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ऑनलाइन होने पर $count फ़ॉलोअर्स को सूचना मिलती है',
      one: 'ऑनलाइन होने पर 1 फ़ॉलोअर को सूचना मिलती है',
    );
    return '$_temp0';
  }

  @override
  String get presenceGoOnline => 'ऑनलाइन हों';

  @override
  String get presenceGoOffline => 'ऑफ़लाइन हों';

  @override
  String dashRequestsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अनुरोध प्रतीक्षा में',
      one: '1 अनुरोध प्रतीक्षा में',
    );
    return '$_temp0';
  }

  @override
  String get dashRequestsHint => 'जल्दी जवाब दें — अनुरोध समाप्त हो जाते हैं';

  @override
  String get dashReview => 'देखें';

  @override
  String get channelChat => 'चैट';

  @override
  String get channelCall => 'वॉइस कॉल';

  @override
  String get channelVideo => 'वीडियो कॉल';

  @override
  String get dashActiveTitle => 'चल रहे सत्र';

  @override
  String get dashResume => 'जारी रखें';

  @override
  String get dashEarningsTitle => 'शुद्ध कमाई';

  @override
  String dashLastDays(int days) {
    return 'पिछले $days दिन';
  }

  @override
  String dashPeriodChip(int days) {
    return '$days दिन';
  }

  @override
  String dashGross(String amount) {
    return 'कुल $amount';
  }

  @override
  String dashFee(String amount) {
    return 'प्लेटफ़ॉर्म शुल्क $amount';
  }

  @override
  String get dashAvailable => 'भुगतान के लिए उपलब्ध';

  @override
  String dashPending(String amount) {
    return '$amount क्लियर हो रहे हैं';
  }

  @override
  String get dashNoTrend => 'पहले सत्रों के बाद आपका कमाई चार्ट यहाँ दिखेगा';

  @override
  String get dashPerformance => 'प्रदर्शन';

  @override
  String get dashStatSessions => 'सत्र';

  @override
  String dashStatSessionsSub(int count) {
    return '$count अनुरोधित';
  }

  @override
  String get dashStatMinutes => 'मिनट';

  @override
  String get dashStatMinutesSub => 'बिल किया गया समय';

  @override
  String get dashStatAcceptance => 'स्वीकृति';

  @override
  String get dashStatAcceptanceSub => 'जवाब दिए गए अनुरोध';

  @override
  String get dashStatRating => 'रेटिंग';

  @override
  String dashStatRatingSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count समीक्षाएँ',
      one: '1 समीक्षा',
    );
    return '$_temp0';
  }

  @override
  String get dashStatRepeat => 'दोबारा आए ग्राहक';

  @override
  String get dashStatRepeatSub => 'फिर से परामर्श लिया';

  @override
  String get dashStatFollowers => 'फ़ॉलोअर्स';

  @override
  String get dashStatFollowersSub => 'लाइव होने पर सूचित';

  @override
  String get dashQuickActions => 'त्वरित कार्य';

  @override
  String get dashActionGoLive => 'लाइव जाएँ';

  @override
  String get dashActionPredictions => 'भविष्यवाणियाँ';

  @override
  String get dashActionRates => 'मेरी दरें';

  @override
  String get dashActionHours => 'कार्य समय';

  @override
  String get dashActionReviews => 'समीक्षाएँ';

  @override
  String get dashActionPayouts => 'भुगतान';

  @override
  String get dashProfileTitle => 'प्रोफ़ाइल की मज़बूती';

  @override
  String get dashProfileHint => 'पूरी प्रोफ़ाइल को ज़्यादा परामर्श मिलते हैं';

  @override
  String get dashTipHeadline => 'एक शीर्षक जोड़ें';

  @override
  String get dashTipBio => 'विस्तृत परिचय लिखें';

  @override
  String get dashTipBanner => 'कवर इमेज जोड़ें';

  @override
  String get dashTipRates => 'अपनी प्रति-मिनट दरें तय करें';

  @override
  String get dashTipLanguages => 'अपनी भाषाएँ जोड़ें';

  @override
  String get dashTipSkills => 'कम से कम 3 विशेषज्ञताएँ जोड़ें';

  @override
  String get dashLoadFailed => 'यह भाग लोड नहीं हो सका';

  @override
  String dashPerMin(String amount) {
    return '$amount/मिनट';
  }

  @override
  String get requestsSubtitle => 'अनुरोध समाप्त होने से पहले जवाब दें';

  @override
  String get requestsTabIncoming => 'नए';

  @override
  String get requestsTabActive => 'चालू';

  @override
  String get requestsTabHistory => 'इतिहास';

  @override
  String get requestsAccept => 'स्वीकारें';

  @override
  String get requestsDecline => 'अस्वीकारें';

  @override
  String requestsExpiresIn(int seconds) {
    return '$seconds सेकंड में समाप्त';
  }

  @override
  String get requestsExpired => 'समाप्त';

  @override
  String get requestsEmptyOnlineTitle => 'अनुरोधों की प्रतीक्षा';

  @override
  String get requestsEmptyOnlineBody =>
      'आप ऑनलाइन हैं। नए अनुरोध यहाँ दिखेंगे और आपकी स्क्रीन पर भी आएँगे।';

  @override
  String get requestsActiveEmptyTitle => 'कोई चालू सत्र नहीं';

  @override
  String get requestsActiveEmptyBody =>
      'स्वीकार किए गए अनुरोध सत्र ख़त्म होने तक यहाँ रहते हैं।';

  @override
  String get requestsHistoryEmptyTitle => 'अभी तक कोई पूरा सत्र नहीं';

  @override
  String get requestsHistoryEmptyBody =>
      'पूरे हुए परामर्श और आपकी कमाई यहाँ दिखेगी।';

  @override
  String requestsEarned(String amount) {
    return 'कमाई $amount';
  }

  @override
  String requestsMinutes(int count) {
    return '$count मिनट';
  }

  @override
  String get requestsLiveNow => 'अभी लाइव';

  @override
  String get requestsDeclineTitle => 'आप अस्वीकार क्यों कर रहे हैं?';

  @override
  String get requestsDeclineBusy => 'अभी व्यस्त हूँ';

  @override
  String get requestsDeclineUnavailable => 'उपलब्ध नहीं';

  @override
  String get requestsDeclineExpertise => 'मेरी विशेषज्ञता से बाहर';

  @override
  String get requestsActionFailed =>
      'यह पूरा नहीं हो सका। कृपया फिर कोशिश करें।';

  @override
  String requestsNewTitle(String channel) {
    return 'नया $channel अनुरोध';
  }

  @override
  String get requestsCustomerFallback => 'एक ग्राहक';

  @override
  String get requestsLoadError => 'आपके अनुरोध लोड नहीं हो सके';

  @override
  String get timeJustNow => 'अभी';

  @override
  String timeMinutesAgo(int n) {
    return '$n मिनट पहले';
  }

  @override
  String timeHoursAgo(int n) {
    return '$n घंटे पहले';
  }

  @override
  String get timeToday => 'आज';

  @override
  String get timeYesterday => 'कल';

  @override
  String get statusRequested => 'प्रतीक्षा में';

  @override
  String get statusAccepted => 'जुड़ रहा है';

  @override
  String get statusActive => 'लाइव';

  @override
  String get statusEnded => 'पूरा हुआ';

  @override
  String get statusRejected => 'अस्वीकृत';

  @override
  String get statusCancelled => 'रद्द';

  @override
  String get statusExpired => 'छूट गया';

  @override
  String get statusNoShow => 'ग्राहक नहीं आया';

  @override
  String get statusFailed => 'विफल';

  @override
  String get detailTitle => 'परामर्श';

  @override
  String get detailLoadError => 'यह परामर्श लोड नहीं हो सका।';

  @override
  String get detailQuestion => 'उनका प्रश्न';

  @override
  String get detailSession => 'सत्र';

  @override
  String get detailRequestedAt => 'अनुरोध समय';

  @override
  String get detailDuration => 'बिल किया गया समय';

  @override
  String get detailRate => 'आपकी दर';

  @override
  String get detailCustomerPaid => 'ग्राहक ने चुकाया';

  @override
  String get detailYouEarned => 'आपकी कमाई';

  @override
  String get detailRating => 'ग्राहक रेटिंग';

  @override
  String get detailKundali => 'ग्राहक की कुंडली';

  @override
  String get detailOpenChat => 'बातचीत खोलें';

  @override
  String get chatsSearch => 'नाम से खोजें';

  @override
  String chatsSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count नए संदेश',
      one: '1 नया संदेश',
      zero: 'कोई नया संदेश नहीं',
    );
    return '$_temp0';
  }

  @override
  String get chatsRecent => 'हाल के';

  @override
  String get chatsEmptyTitle => 'अभी कोई बातचीत नहीं';

  @override
  String get chatsEmptyBody =>
      'अनुरोध स्वीकार करने के बाद ग्राहकों से बातचीत यहाँ दिखेगी।';

  @override
  String chatsNoMatch(String query) {
    return '“$query” से कोई चैट नहीं मिली';
  }

  @override
  String get chatsLoadError => 'आपकी चैट लोड नहीं हो सकीं';

  @override
  String get earnClearing => 'क्लियर हो रहा';

  @override
  String get earnLifetime => 'अब तक कुल';

  @override
  String earnCycle(int days, String fee) {
    return 'हर $days दिन में भुगतान · $fee% प्लेटफ़ॉर्म शुल्क';
  }

  @override
  String get earnTabLedger => 'खाता';

  @override
  String get earnTabPayouts => 'भुगतान';

  @override
  String get earnTabDocuments => 'दस्तावेज़';

  @override
  String get earnKindAll => 'सभी';

  @override
  String get earnKindConsultation => 'परामर्श';

  @override
  String get earnKindGift => 'उपहार';

  @override
  String get earnKindPrediction => 'भविष्यवाणियाँ';

  @override
  String get earnKindStore => 'स्टोर बिक्री';

  @override
  String get earnKindAffiliate => 'रेफ़रल कमीशन';

  @override
  String get earnKindBonus => 'बोनस';

  @override
  String get earnKindAdjustment => 'समायोजन';

  @override
  String earnEntryFee(String percent, String amount) {
    return '$amount पर $percent% शुल्क';
  }

  @override
  String earnEntryClears(String date) {
    return '$date को क्लियर होगा';
  }

  @override
  String get earnEntryReady => 'भुगतान के लिए तैयार';

  @override
  String get earnEntryPaid => 'भुगतान हो चुका';

  @override
  String get earnLedgerEmptyTitle => 'अभी कोई कमाई नहीं';

  @override
  String get earnLedgerEmptyBody =>
      'आपके हर परामर्श, उपहार और भविष्यवाणी की कमाई यहाँ दर्ज होती है।';

  @override
  String get earnLedgerFilteredEmpty => 'इस श्रेणी में अभी कुछ नहीं';

  @override
  String get earnPayoutsEmptyTitle => 'अभी कोई भुगतान नहीं';

  @override
  String get earnPayoutsEmptyBody =>
      'क्लियर हुई कमाई हर भुगतान चक्र में आपके बैंक खाते में भेजी जाती है।';

  @override
  String get earnDocsEmptyTitle => 'अभी कोई दस्तावेज़ नहीं';

  @override
  String get earnDocsEmptyBody =>
      'भुगतान के बाद कमाई विवरण और TDS प्रमाणपत्र यहाँ दिखेंगे।';

  @override
  String get earnLoadError => 'यह सूची लोड नहीं हो सकी';

  @override
  String get payoutStatusPending => 'निर्धारित';

  @override
  String get payoutStatusProcessing => 'प्रक्रिया में';

  @override
  String get payoutStatusPaid => 'भुगतान हुआ';

  @override
  String get payoutStatusFailed => 'विफल';

  @override
  String get payoutStatusOnHold => 'रोका गया';

  @override
  String get payoutStatusCancelled => 'रद्द';

  @override
  String payoutEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कमाई',
      one: '1 कमाई',
    );
    return '$_temp0';
  }

  @override
  String payoutPaidOn(String date) {
    return '$date को भुगतान';
  }

  @override
  String get docKindCustomerInvoice => 'ग्राहक चालान';

  @override
  String get docKindAstrologerInvoice => 'कमाई विवरण';

  @override
  String get docKindTds => 'TDS प्रमाणपत्र';

  @override
  String get docKindGst => 'GST चालान';

  @override
  String get docKindCreditNote => 'क्रेडिट नोट';

  @override
  String get docKindStore => 'स्टोर टैक्स चालान';

  @override
  String docTax(String amount) {
    return 'कर $amount';
  }

  @override
  String get docDownloadFailed => 'यह दस्तावेज़ डाउनलोड नहीं हो सका';

  @override
  String get payoutTitle => 'भुगतान';

  @override
  String get payoutLoadError => 'यह भुगतान लोड नहीं हो सका।';

  @override
  String get payoutBreakdown => 'विवरण';

  @override
  String get payoutGross => 'आपकी कमाई';

  @override
  String get payoutTds => 'काटा गया TDS';

  @override
  String get payoutOther => 'अन्य कटौती';

  @override
  String get payoutNet => 'आपके बैंक में भेजा गया';

  @override
  String get payoutTimeline => 'स्थिति';

  @override
  String get payoutStepScheduled => 'भुगतान निर्धारित';

  @override
  String get payoutStepInitiated => 'बैंक ट्रांसफ़र शुरू';

  @override
  String get payoutStepPaid => 'आपके बैंक में जमा';

  @override
  String get payoutStepFailed => 'ट्रांसफ़र विफल';

  @override
  String get payoutStepOnHold => 'रोका गया — हमारी टीम समीक्षा कर रही है';

  @override
  String get payoutStepCancelled => 'भुगतान रद्द';

  @override
  String get payoutUtr => 'बैंक संदर्भ (UTR)';

  @override
  String get payoutCopied => 'कॉपी हो गया';

  @override
  String get payoutIncluded => 'शामिल कमाई';

  @override
  String get payoutCopy => 'कॉपी करें';

  @override
  String get commonSave => 'सहेजें';

  @override
  String get commonSaved => 'सहेज लिया';

  @override
  String get commonSaveFailed => 'सहेजा नहीं जा सका। कृपया फिर कोशिश करें।';

  @override
  String get commonCancel => 'रद्द करें';

  @override
  String get commonRequired => 'आवश्यक';

  @override
  String get commonLoadFailed => 'यह पेज लोड नहीं हो सका';

  @override
  String get verifUnverified => 'असत्यापित';

  @override
  String get verifSubmitted => 'समीक्षा में';

  @override
  String get verifVerified => 'सत्यापित';

  @override
  String get verifFeatured => 'फ़ीचर्ड';

  @override
  String get verifUnverifiedHint =>
      'सत्यापित बैज पाने के लिए अपने दस्तावेज़ जमा करें।';

  @override
  String get verifSubmittedHint =>
      'हमारी टीम आपके दस्तावेज़ों की समीक्षा कर रही है। इसमें आमतौर पर 1–2 दिन लगते हैं।';

  @override
  String get verifVerifiedHint =>
      'आपकी पहचान सत्यापित है। ग्राहकों को आपकी प्रोफ़ाइल पर सत्यापित बैज दिखता है।';

  @override
  String get profileStatYears => 'वर्ष';

  @override
  String get profileChangePhoto => 'फ़ोटो बदलें';

  @override
  String get profilePhotoUpdated => 'फ़ोटो अपडेट हो गई';

  @override
  String get profilePhotoFailed => 'आपकी फ़ोटो अपडेट नहीं हो सकी';

  @override
  String get profileGroupPractice => 'आपकी सेवा';

  @override
  String get profileGroupGrowth => 'आगे बढ़ें';

  @override
  String get profileGroupAccount => 'खाता';

  @override
  String get profileGroupSupport => 'सहायता और नियम';

  @override
  String get profileEdit => 'प्रोफ़ाइल संपादित करें';

  @override
  String get profileEditSub => 'कवर, परिचय, विशेषज्ञता और भाषाएँ';

  @override
  String get profileRates => 'दरें';

  @override
  String get profileRatesSub => 'ग्राहक प्रति मिनट कितना चुकाते हैं';

  @override
  String get profileHours => 'उपलब्धता और समय';

  @override
  String get profileHoursSub => 'परामर्श के प्रकार और साप्ताहिक समय';

  @override
  String get profileGoLiveSub => 'अपने फ़ॉलोअर्स के लिए लाइव प्रसारण';

  @override
  String get profilePredictionsSub =>
      'ग्राहकों द्वारा मंगाई गई भविष्यवाणियाँ लिखें';

  @override
  String get profileFeatured => 'फ़ीचर्ड स्लॉट';

  @override
  String get profileFeaturedSub => 'ग्राहक ऐप में प्रमोशन पाएँ';

  @override
  String get profileKyc => 'KYC और बैंक';

  @override
  String get profileKycSub => 'सत्यापन दस्तावेज़ और भुगतान खाता';

  @override
  String get profileLanguage => 'ऐप की भाषा';

  @override
  String get profileHelp => 'सहायता केंद्र';

  @override
  String get profileContact => 'सहायता से संपर्क करें';

  @override
  String get profileTerms => 'सेवा की शर्तें';

  @override
  String get profilePrivacy => 'गोपनीयता नीति';

  @override
  String get profileLogout => 'लॉग आउट';

  @override
  String get profileLogoutTitle => 'लॉग आउट करें?';

  @override
  String get profileLogoutBody =>
      'आपको अपने फ़ोन नंबर से फिर से साइन इन करना होगा।';

  @override
  String profileVersion(String version) {
    return 'संस्करण $version';
  }

  @override
  String get editCover => 'प्रोफ़ाइल कवर';

  @override
  String get editCoverHint =>
      'आपकी सार्वजनिक प्रोफ़ाइल पर फ़ोटो के पीछे दिखता है। चौड़ी तस्वीरें (लगभग 3:1) सबसे अच्छी लगती हैं।';

  @override
  String get editCoverChange => 'कवर बदलें';

  @override
  String get editCoverRemove => 'हटाएँ';

  @override
  String get editCoverFailed =>
      'कवर अपलोड नहीं हो सका। 5 MB से छोटी JPG या PNG इस्तेमाल करें।';

  @override
  String get editAbout => 'आपके बारे में';

  @override
  String get editDisplayName => 'प्रदर्शित नाम';

  @override
  String get editHeadline => 'शीर्षक';

  @override
  String get editHeadlineHint => 'जैसे वैदिक ज्योतिषी · करियर और विवाह';

  @override
  String get editBio => 'परिचय';

  @override
  String get editBioHint => 'ग्राहकों को अपने तरीके और अनुभव के बारे में बताएँ';

  @override
  String editBioShort(int count) {
    return 'मज़बूत परिचय के लिए $count और अक्षर लिखें';
  }

  @override
  String get editYears => 'अनुभव के वर्ष';

  @override
  String get editExpertise => 'विशेषज्ञता';

  @override
  String get editExpertiseHint =>
      'चुनने के लिए टैप करें। मुख्य बनाने के लिए चुनी गई विशेषज्ञता को देर तक दबाएँ।';

  @override
  String get editPrimary => 'मुख्य';

  @override
  String get editLanguages => 'आप कौन सी भाषाएँ बोलते हैं';

  @override
  String get editDiscardTitle => 'बदलाव छोड़ें?';

  @override
  String get editDiscard => 'छोड़ें';

  @override
  String get editKeepEditing => 'संपादन जारी रखें';

  @override
  String get ratesSubtitle =>
      'ग्राहक प्रति मिनट कितना चुकाते हैं। बदलाव नए सत्रों पर लागू होंगे।';

  @override
  String ratesYouEarn(String amount, String fee) {
    return '$fee% प्लेटफ़ॉर्म शुल्क के बाद आपकी कमाई लगभग $amount/मिनट';
  }

  @override
  String get hoursChannels => 'परामर्श के प्रकार';

  @override
  String get hoursChannelsHint =>
      'ग्राहक केवल वही प्रकार चुन सकते हैं जो आप स्वीकार करते हैं।';

  @override
  String get hoursNeedChannel => 'कम से कम एक प्रकार चालू रखें';

  @override
  String get hoursSchedule => 'साप्ताहिक समय';

  @override
  String get hoursScheduleHint =>
      'ग्राहकों को आपके सामान्य समय के रूप में दिखता है। ऑनलाइन आपको खुद होना होगा।';

  @override
  String get hoursOff => 'बंद';

  @override
  String get hoursCopyToAll => 'सभी दिनों पर लागू करें';

  @override
  String get hoursInvalid => 'समाप्ति समय शुरू होने के समय के बाद होना चाहिए';

  @override
  String reviewsBasedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count समीक्षाओं के आधार पर',
      one: '1 समीक्षा के आधार पर',
    );
    return '$_temp0';
  }

  @override
  String get reviewsFilterUnreplied => 'जवाब बाकी';

  @override
  String get reviewsFilterLow => '3★ और कम';

  @override
  String get reviewsFilterTop => '5★';

  @override
  String get reviewsReply => 'जवाब दें';

  @override
  String get reviewsYourReply => 'आपका जवाब';

  @override
  String get reviewsReplyHint =>
      'धन्यवाद दें या उनकी प्रतिक्रिया का जवाब दें। जवाब सार्वजनिक होते हैं।';

  @override
  String get reviewsPost => 'जवाब पोस्ट करें';

  @override
  String get reviewsReplyFailed => 'आपका जवाब पोस्ट नहीं हो सका';

  @override
  String get reviewsPending => 'मॉडरेशन की प्रतीक्षा';

  @override
  String get reviewsHidden => 'छिपाया गया';

  @override
  String get reviewsAnonymous => 'ग्राहक';

  @override
  String get reviewsEmptyTitle => 'अभी कोई समीक्षा नहीं';

  @override
  String get reviewsEmptyBody =>
      'ग्राहक हर परामर्श के बाद आपको रेटिंग दे सकते हैं।';

  @override
  String get reviewsNoMatch => 'इस फ़िल्टर में कोई समीक्षा नहीं';

  @override
  String reviewsHelpful(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लोगों को यह उपयोगी लगा',
      one: '1 व्यक्ति को यह उपयोगी लगा',
    );
    return '$_temp0';
  }

  @override
  String get kycStatus => 'सत्यापन';

  @override
  String get kycPan => 'पैन कार्ड';

  @override
  String get kycPanHint =>
      'अगर आपका पैन बदला है या चिह्नित हुआ है तो दोबारा जमा करें।';

  @override
  String get kycPanLabel => 'पैन नंबर';

  @override
  String get kycPanInvalid => 'सही पैन डालें, जैसे ABCDE1234F';

  @override
  String get kycSubmit => 'जमा करें';

  @override
  String get kycSubmitted => 'सत्यापन के लिए जमा किया गया';

  @override
  String get kycPhoto => 'पहचान फ़ोटो';

  @override
  String get kycPhotoHint => 'आपके चेहरे की साफ़, हाल की फ़ोटो।';

  @override
  String get kycUploadPhoto => 'फ़ोटो अपलोड करें';

  @override
  String get kycCertificate => 'प्रमाणपत्र';

  @override
  String get kycCertificateHint =>
      'ज्योतिष योग्यता भरोसा बढ़ाती है और फ़ीचर्ड होने में मदद करती है।';

  @override
  String get kycUploadCertificate => 'प्रमाणपत्र अपलोड करें';

  @override
  String get kycBank => 'भुगतान बैंक खाता';

  @override
  String get kycBankHint =>
      'आपकी कमाई इसी खाते में भेजी जाती है। बदलाव अगले भुगतान से पहले सत्यापित होते हैं।';

  @override
  String get kycHolder => 'खाताधारक का नाम';

  @override
  String get kycAccount => 'खाता संख्या';

  @override
  String get kycAccountConfirm => 'खाता संख्या दोबारा लिखें';

  @override
  String get kycAccountMismatch => 'खाता संख्या मेल नहीं खाती';

  @override
  String get kycIfsc => 'IFSC कोड';

  @override
  String get kycIfscInvalid => 'सही IFSC डालें, जैसे HDFC0001234';

  @override
  String get kycBankName => 'बैंक का नाम (वैकल्पिक)';

  @override
  String get kycBankSave => 'बैंक खाता अपडेट करें';

  @override
  String get kycBankSaved => 'बैंक खाता अपडेट हो गया';

  @override
  String get featIntro =>
      'ग्राहक ऐप की प्रमुख जगहों पर दिखें। हमारी टीम हर अनुरोध की समीक्षा करती है; मंज़ूरी के बाद शुल्क आपकी कमाई से काटा जाता है।';

  @override
  String get featHomeHero => 'होम स्पॉटलाइट';

  @override
  String get featHomeHeroSub => 'ग्राहक होम स्क्रीन पर सबसे ऊपर';

  @override
  String get featCategoryTop => 'श्रेणी में सबसे ऊपर';

  @override
  String get featCategoryTopSub => 'एक विशेषज्ञता की सूची में पहला स्थान';

  @override
  String get featSearchBoost => 'खोज बूस्ट';

  @override
  String get featSearchBoostSub => 'खोज और ज्योतिषी सूचियों में ऊपर';

  @override
  String featPerDay(String amount) {
    return '$amount/दिन';
  }

  @override
  String get featRequest => 'स्लॉट का अनुरोध करें';

  @override
  String get featDates => 'तारीखें';

  @override
  String get featPickDates => 'तारीखें चुनें';

  @override
  String featMaxDays(int days) {
    return 'एक स्लॉट अधिकतम $days दिन';
  }

  @override
  String get featCategory => 'श्रेणी';

  @override
  String featTotal(String amount, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन',
      one: '1 दिन',
    );
    return '$_temp0 के लिए $amount';
  }

  @override
  String get featSend => 'अनुरोध भेजें';

  @override
  String get featSent =>
      'अनुरोध भेज दिया गया। समीक्षा के बाद हम आपको सूचित करेंगे।';

  @override
  String get featMine => 'आपके स्लॉट';

  @override
  String get featEmpty => 'आपने अभी तक कोई स्लॉट नहीं मांगा है';

  @override
  String get featStatusRequested => 'समीक्षा में';

  @override
  String get featStatusScheduled => 'निर्धारित';

  @override
  String get featStatusExpired => 'समाप्त';

  @override
  String get notifMarkAll => 'सभी को पढ़ा हुआ करें';

  @override
  String get notifMarkRead => 'पढ़ा हुआ करें';

  @override
  String get notifFilterUnread => 'अपठित';

  @override
  String get notifEmptyTitle => 'सब देख लिया';

  @override
  String get notifEmptyBody => 'अनुरोध, भुगतान और समीक्षाएँ यहाँ दिखेंगी।';

  @override
  String get notifUnreadEmpty => 'कोई अपठित सूचना नहीं';

  @override
  String get notifLoadError => 'सूचनाएँ लोड नहीं हो सकीं';

  @override
  String get obTitle => 'TalkAcharya ज्योतिषी बनें';

  @override
  String obWelcome(String name) {
    return 'स्वागत है, $name';
  }

  @override
  String get obWelcomeBody =>
      'ये चरण पूरे करें और अपनी प्रोफ़ाइल जमा करें। ज़्यादातर ज्योतिषी लगभग 10 मिनट में पूरा कर लेते हैं।';

  @override
  String get obStepProfile => 'आपकी प्रोफ़ाइल';

  @override
  String get obStepProfileSub => 'शीर्षक, परिचय और अनुभव';

  @override
  String get obStepExpertise => 'विशेषज्ञता और भाषाएँ';

  @override
  String get obStepExpertiseSub => 'आप क्या करते हैं और कौन सी भाषा बोलते हैं';

  @override
  String get obStepIdentity => 'पहचान सत्यापन';

  @override
  String get obStepIdentitySub => 'पैन और एक साफ़ फ़ोटो';

  @override
  String get obStepBank => 'भुगतान खाता';

  @override
  String get obStepBankSub => 'जहाँ हम आपकी कमाई भेजेंगे';

  @override
  String get obStepReview => 'जाँचें और जमा करें';

  @override
  String get obStepReviewSub => 'अपनी प्रोफ़ाइल हमारी टीम को भेजें';

  @override
  String obProgress(int done, int total) {
    return '$total में से $done पूरे';
  }

  @override
  String get obStart => 'शुरू करें';

  @override
  String get obContinue => 'जारी रखें';

  @override
  String get obRejectedTitle => 'आपके आवेदन में बदलाव ज़रूरी हैं';

  @override
  String get obRejectedHint => 'अपनी प्रोफ़ाइल अपडेट करें और फिर से जमा करें।';

  @override
  String get obReviewTitle => 'आवेदन की समीक्षा हो रही है';

  @override
  String get obReviewBody =>
      'हमारी टीम आपकी प्रोफ़ाइल और दस्तावेज़ों की जाँच कर रही है। मंज़ूरी मिलते ही आपको सूचना मिलेगी — आमतौर पर 1–2 कार्य दिवसों में।';

  @override
  String get obReviewSubmitted => 'आवेदन जमा किया गया';

  @override
  String get obReviewChecking => 'प्रोफ़ाइल और दस्तावेज़ जाँच';

  @override
  String get obReviewLive => 'TalkAcharya पर परामर्श शुरू करें';

  @override
  String get obCheckStatus => 'स्थिति देखें';

  @override
  String get obSuspendedTitle => 'खाता निलंबित';

  @override
  String get obSuspendedBody =>
      'आपका ज्योतिषी खाता निलंबित है। कारण और दोबारा शुरू करने का तरीका जानने के लिए सहायता से संपर्क करें।';

  @override
  String get obNotAstroTitle => 'यह ज्योतिषी खाता नहीं है';

  @override
  String get obNotAstroBody =>
      'यह फ़ोन नंबर ज्योतिषी के रूप में पंजीकृत नहीं है। अगर यह गलती है तो सहायता से संपर्क करें।';

  @override
  String get wizTitle => 'अपनी प्रोफ़ाइल बनाएँ';

  @override
  String wizStepOf(int step, int total) {
    return 'चरण $step / $total';
  }

  @override
  String get wizNext => 'सहेजें और आगे बढ़ें';

  @override
  String get wizBack => 'पीछे';

  @override
  String get wizProfileIntro => 'परामर्श से पहले ग्राहक यही पढ़ते हैं।';

  @override
  String get wizBioRequired => 'ग्राहकों को अपने बारे में कुछ बताएँ';

  @override
  String get wizEmail => 'ईमेल पता';

  @override
  String get wizEmailRequired => 'अपना ईमेल पता डालें';

  @override
  String get wizEmailInvalid => 'सही ईमेल पता डालें';

  @override
  String get avatarEditTitle => 'प्रोफ़ाइल फ़ोटो संपादित करें';

  @override
  String get avatarCropHint =>
      'फ़ोटो को खींचकर गोले में रखें। ज़ूम करने के लिए स्लाइडर का उपयोग करें।';

  @override
  String get avatarEraseHint =>
      'बैकग्राउंड को पारदर्शी बनाने के लिए उस पर ब्रश चलाएँ। आखिरी बदलाव हटाने के लिए वापस करें दबाएँ।';

  @override
  String get avatarBrushSize => 'ब्रश का आकार';

  @override
  String get avatarZoom => 'ज़ूम';

  @override
  String get avatarUndo => 'वापस करें';

  @override
  String get avatarBackToCrop => 'मिटाकर फिर से क्रॉप करें';

  @override
  String get avatarRotate => 'घुमाएँ';

  @override
  String get avatarEraseBackground => 'बैकग्राउंड मिटाएँ';

  @override
  String get wizExpertiseIntro =>
      'वे विषय चुनें जिन पर आप परामर्श देते हैं और जो भाषाएँ आप बोलते हैं।';

  @override
  String get wizPickSkill => 'कम से कम एक विशेषज्ञता चुनें';

  @override
  String get wizPickLanguage => 'कम से कम एक भाषा चुनें';

  @override
  String get wizIdentityIntro =>
      'ग्राहकों की सुरक्षा के लिए हम हर ज्योतिषी का सत्यापन करते हैं। आपके दस्तावेज़ कभी सार्वजनिक नहीं होते।';

  @override
  String get wizPanDone => 'पैन जमा हो गया';

  @override
  String get wizPhotoDone => 'फ़ोटो जमा हो गई';

  @override
  String get wizReplace => 'बदलें';

  @override
  String get wizPhotoRequired => 'आगे बढ़ने के लिए फ़ोटो अपलोड करें';

  @override
  String get wizBankIntro =>
      'हर भुगतान चक्र के बाद आपकी कमाई इसी खाते में भेजी जाती है।';

  @override
  String get wizBankDone => 'बैंक खाता जोड़ा गया';

  @override
  String get wizBankUpdate => 'विवरण बदलें';

  @override
  String get wizReviewIntro =>
      'जाँच लें कि सब पूरा है, फिर जमा करें। हमारी टीम आमतौर पर 1–2 कार्य दिवसों में समीक्षा करती है।';

  @override
  String get wizSubmit => 'समीक्षा के लिए जमा करें';

  @override
  String get wizGapBank => 'बैंक खाता';

  @override
  String get wizStillMissing => 'पहले चिह्नित चीज़ें पूरी करें';

  @override
  String get wizFix => 'ठीक करें';

  @override
  String get wizSubmitted => 'प्रोफ़ाइल जमा हो गई!';

  @override
  String roomWaiting(String name) {
    return '$name के जुड़ने की प्रतीक्षा…';
  }

  @override
  String get roomEnd => 'समाप्त करें';

  @override
  String get roomEndTitle => 'यह परामर्श समाप्त करें?';

  @override
  String get roomEndBody => 'ग्राहक की बिलिंग रुक जाएगी और चैट बंद हो जाएगी।';

  @override
  String get roomCallEndBody => 'कॉल खत्म होते ही ग्राहक की बिलिंग रुक जाएगी।';

  @override
  String get roomEndFailed => 'परामर्श समाप्त नहीं हो सका';

  @override
  String get roomLowBalance => 'ग्राहक का बैलेंस कम है — जल्दी समाप्त करें';

  @override
  String roomRunway(int minutes) {
    return '≈$minutes मिनट बाकी';
  }

  @override
  String get roomTranslate => 'स्वतः अनुवाद';

  @override
  String get roomComposerHint => 'अपना जवाब लिखें';

  @override
  String get roomLoadError => 'यह परामर्श खुल नहीं सका';

  @override
  String get roomEndedTitle => 'परामर्श पूरा हुआ';

  @override
  String roomEndedBody(String name) {
    return '$name का मार्गदर्शन करने के लिए धन्यवाद।';
  }

  @override
  String get roomNotHeldBody =>
      'यह परामर्श नहीं हो पाया, इसलिए कोई बिलिंग नहीं हुई।';

  @override
  String get roomBackToRequests => 'अनुरोधों पर वापस जाएँ';

  @override
  String get sharedTitle => 'ग्राहक द्वारा साझा किया गया';

  @override
  String get sharedNone => 'कोई जन्म विवरण साझा नहीं';

  @override
  String get sharedNoneHint =>
      'कुंडली देखने के लिए ग्राहक से जन्म विवरण साझा करने को कहें।';

  @override
  String get sharedTimeUnknown => 'जन्म समय ज्ञात नहीं';

  @override
  String get sharedViewMatch => 'मिलान रिपोर्ट देखें';

  @override
  String get sharedMatchTitle => 'कुंडली मिलान';

  @override
  String sharedPoints(String points, String max) {
    return '$max में से $points गुण';
  }

  @override
  String get sharedNew => 'ग्राहक ने नए विवरण साझा किए';

  @override
  String get sharedAvailable => 'जन्म विवरण साझा';

  @override
  String get matchReportTitle => 'मिलान रिपोर्ट';

  @override
  String get matchKootas => 'गुण तालिका';

  @override
  String get matchDoshas => 'दोष';

  @override
  String get matchDoshaNadi => 'नाड़ी दोष';

  @override
  String get matchDoshaBhakoot => 'भकूट दोष';

  @override
  String get matchDoshaGana => 'गण दोष';

  @override
  String get matchNoDoshas => 'कोई बड़ा दोष नहीं';

  @override
  String get matchLoadError => 'मिलान रिपोर्ट लोड नहीं हो सकी';

  @override
  String sessionLiveBanner(String name) {
    return '$name के साथ लाइव';
  }

  @override
  String get sessionReturn => 'वापस जाएँ';

  @override
  String get liveSendPhoto => 'फ़ोटो भेजें';

  @override
  String get livePhotoFailed => 'फ़ोटो नहीं भेजी जा सकी';

  @override
  String get livePhotoLabel => 'फ़ोटो';

  @override
  String get errGeneric => 'कुछ गड़बड़ हो गई। कृपया फिर कोशिश करें।';

  @override
  String get errNetwork => 'सर्वर से संपर्क नहीं हो सका। अपना कनेक्शन जाँचें।';

  @override
  String get errTimeout => 'सर्वर ने जवाब देने में बहुत समय लिया।';

  @override
  String get errSession =>
      'आपका सत्र समाप्त हो गया। कृपया फिर से साइन इन करें।';

  @override
  String get errForbidden => 'आपके पास इसकी अनुमति नहीं है।';

  @override
  String get errNotFound => 'यह नहीं मिला — शायद हटा दिया गया है।';

  @override
  String get errServer =>
      'हमारे सर्वर में समस्या आ गई। कृपया थोड़ी देर बाद कोशिश करें।';

  @override
  String get errRateLimited =>
      'बहुत अधिक प्रयास। कृपया थोड़ा रुककर फिर कोशिश करें।';

  @override
  String get errOtpInvalid => 'कोड गलत है या समय समाप्त हो गया है।';

  @override
  String get errOtpMaxAttempts => 'बहुत बार गलत कोड। नया कोड मंगाएँ।';

  @override
  String get errAuthWrongApp =>
      'यह नंबर दूसरे TalkAcharya ऐप के लिए पंजीकृत है।';

  @override
  String get callMinimize => 'छोटा करें';

  @override
  String get callTapToReturn => 'कॉल पर लौटने के लिए टैप करें';

  @override
  String get callWaiting => 'प्रतीक्षा…';

  @override
  String get profileSounds => 'ध्वनि';

  @override
  String get profileSoundsDesc => 'रिंगटोन, कॉल और चैट की आवाज़ें';

  @override
  String get profileHapticFeedback => 'कंपन';

  @override
  String get profileHapticFeedbackDesc => 'बटन और अलर्ट पर कंपन';

  @override
  String get profileSoundVibration => 'ध्वनि और कंपन';

  @override
  String get profileSoundVibrationSub => 'रिंगटोन, आवाज़ें और कंपन';

  @override
  String get roomViewSummary => 'सारांश';

  @override
  String get callVideoPausedWeak => 'वीडियो रुका — नेटवर्क कमज़ोर है';

  @override
  String get roomFollowUpOpen => 'निःशुल्क फ़ॉलो-अप — उत्तर के लिए शुल्क नहीं';

  @override
  String roomFollowUpHours(int hours) {
    return 'निःशुल्क फ़ॉलो-अप और $hours घंटे खुला';
  }

  @override
  String roomFollowUpMinutes(int minutes) {
    return 'निःशुल्क फ़ॉलो-अप और $minutes मिनट खुला';
  }

  @override
  String get roomFollowUpHint => 'उत्तर दें (निःशुल्क फ़ॉलो-अप)';

  @override
  String get chatsFollowUpOpen => 'निःशुल्क फ़ॉलो-अप खुला';

  @override
  String chatsYouPrefix(String body) {
    return 'आप: $body';
  }

  @override
  String get quickReplies => 'त्वरित उत्तर';

  @override
  String get quickRepliesHint => 'टैप करें, संदेश बॉक्स में आ जाएगा';

  @override
  String get quickRepliesAdd => 'नया त्वरित उत्तर';

  @override
  String get quickRepliesNewHint => 'जो आप अक्सर लिखते हैं';

  @override
  String get quickRepliesDelete => 'हटाएं';

  @override
  String get quickRepliesSaveFailed => 'उत्तर सहेजा नहीं जा सका।';

  @override
  String get commonClose => 'बंद करें';

  @override
  String get roomCustomerToppingUp =>
      'ग्राहक पैसे जोड़ रहे हैं — सत्र रुका है, शुल्क नहीं लग रहा';

  @override
  String liveWaitingCount(int count) {
    return '$count प्रतीक्षा में';
  }

  @override
  String get liveWaitingTooltip =>
      'निजी परामर्श चाहने वाले दर्शक — वे आपकी कतार में हैं';

  @override
  String get callPoorConnection => 'नेटवर्क कमज़ोर है';

  @override
  String get callPeerPoorConnection => 'ग्राहक का नेटवर्क कमज़ोर है';

  @override
  String get callBothPoorConnection => 'दोनों ओर नेटवर्क कमज़ोर है';

  @override
  String get callShowChart => 'कुंडली';

  @override
  String get callHideChart => 'कुंडली छिपाएं';

  @override
  String get roomSearch => 'खोजें';

  @override
  String get roomSearchHint => 'इस बातचीत में खोजें';

  @override
  String get roomSearchEmpty => 'कुछ नहीं मिला';

  @override
  String get earnTabGifts => 'उपहार';

  @override
  String get earnGiftsEmptyTitle => 'अभी कोई उपहार नहीं';

  @override
  String get earnGiftsEmptyBody =>
      'आपके लाइव सत्र और परामर्श में मिले उपहार यहाँ दिखेंगे।';

  @override
  String get earnGiftFromLive => 'लाइव सत्र';

  @override
  String get earnGiftFromConsultation => 'परामर्श';

  @override
  String get roomDownloadTranscript => 'यह बातचीत सहेजें';

  @override
  String get predQueueTitle => 'भविष्यवाणी कतार';

  @override
  String get predQueueSubtitle => 'लिखे जाने की प्रतीक्षा में';

  @override
  String get predQueueEmptyTitle => 'कुछ भी प्रतीक्षा में नहीं';

  @override
  String get predQueueEmptyBody => 'नई भविष्यवाणी के अनुरोध यहाँ दिखेंगे।';

  @override
  String get predWorkTitle => 'भविष्यवाणी लिखें';

  @override
  String get predWorkTitleField => 'शीर्षक';

  @override
  String get predWorkBodyField => 'भविष्यवाणी';

  @override
  String predWorkWords(int count) {
    return '$count शब्द';
  }

  @override
  String get predWorkSaving => 'सहेजा जा रहा है…';

  @override
  String get predWorkSaved => 'सहेजा गया';

  @override
  String get predWorkClaim => 'लें';

  @override
  String get predWorkRelease => 'छोड़ें';

  @override
  String get predWorkDelivered => 'भेजा गया';

  @override
  String get predWorkDeliver => 'भविष्यवाणी भेजें';

  @override
  String get goLiveTitle => 'लाइव जाएं';

  @override
  String get goLiveSubtitle => 'लाइव टैब देख रहे सभी लोगों तक प्रसारण करें';

  @override
  String get goLiveStillLive => 'अभी भी लाइव — जारी रखने के लिए दोबारा जुड़ें';

  @override
  String get goLiveScheduled => 'निर्धारित — तैयार हों तो शुरू करें';

  @override
  String get goLiveRejoin => 'दोबारा जुड़ें';

  @override
  String get goLiveStart => 'शुरू करें';

  @override
  String get goLiveNewSession => 'नया सत्र शुरू करें';

  @override
  String get goLiveTitleField => 'यह सत्र किस बारे में है?';

  @override
  String get goLiveTitleHint => 'जैसे शाम का प्रश्नोत्तर — करियर';

  @override
  String get goLiveHelp =>
      'दर्शकों को यही शीर्षक दिखेगा। लाइव जाते ही आपका कैमरा और माइक चालू हो जाएंगे।';

  @override
  String get goLiveStarting => 'शुरू हो रहा है…';

  @override
  String get goLivePast => 'पिछले सत्र';

  @override
  String goLivePeak(int count) {
    return 'अधिकतम $count';
  }

  @override
  String goLiveJoined(int count) {
    return '$count जुड़े';
  }

  @override
  String goLiveGifts(String currency, String amount) {
    return '$currency $amount उपहार';
  }

  @override
  String get kundaliTitle => 'कुंडली';

  @override
  String kundaliTitleFor(String name) {
    return '$name की कुंडली';
  }

  @override
  String get kundaliTabCharts => 'चार्ट';

  @override
  String get kundaliTabPlanets => 'ग्रह';

  @override
  String get kundaliTabDasha => 'दशा';

  @override
  String get kundaliTabYogas => 'योग';

  @override
  String get kundaliTabDoshas => 'दोष';

  @override
  String get kundaliTabOverview => 'सारांश';

  @override
  String get kundaliTabRemedies => 'उपाय';

  @override
  String get kundaliTabBhava => 'भाव';

  @override
  String get kundaliTabGochar => 'गोचर';

  @override
  String get kundaliTabNumbers => 'अंक';

  @override
  String get kundaliTabAdvanced => 'विस्तृत';

  @override
  String get hostEndTitle => 'सत्र समाप्त करें?';

  @override
  String get hostStayLive => 'लाइव रहें';

  @override
  String get hostEndSession => 'सत्र समाप्त करें';

  @override
  String get hostEnd => 'समाप्त';

  @override
  String get hostChatHint => 'दर्शकों को उत्तर दें…';

  @override
  String get hostSlowMode => 'धीमा मोड';

  @override
  String get hostSlowModeBody =>
      'दो संदेशों के बीच दर्शक को कितनी देर रुकना होगा';

  @override
  String get hostPin => 'इस संदेश को पिन करें';

  @override
  String get hostHide => 'इस संदेश को छिपाएं';

  @override
  String get hostRemove => 'इस दर्शक को हटाएं';

  @override
  String get hostRemoveBody => 'वे इस स्ट्रीम में दोबारा नहीं जुड़ पाएंगे';

  @override
  String get otpResend => 'कोड दोबारा भेजें';

  @override
  String get kundaliAllCharts => 'सभी चार्ट — D1 से D60';

  @override
  String get kundaliNoYogas => 'कोई उल्लेखनीय योग नहीं मिला।';

  @override
  String get kundaliNoData => 'कोई डेटा नहीं';

  @override
  String predWorkTooShort(int min, int count) {
    return 'कम से कम $min शब्द चाहिए (अभी $count)।';
  }

  @override
  String get authTitle => 'स्वागत है, आचार्य जी';

  @override
  String get authSubtitle =>
      'अपने मोबाइल नंबर से साइन इन करें और उन लोगों तक पहुँचें जो आपके मार्गदर्शन की प्रतीक्षा कर रहे हैं।';

  @override
  String get authPhoneLabel => 'मोबाइल नंबर';

  @override
  String get authPhoneHint => '10 अंकों का नंबर';

  @override
  String get authContinue => 'आगे बढ़ें';

  @override
  String get authLegalBefore => 'मैं ';

  @override
  String get authLegalTerms => 'सेवा की शर्तों';

  @override
  String get authLegalBetween => ' और ';

  @override
  String get authLegalPrivacy => 'गोपनीयता नीति';

  @override
  String get authLegalAfter => ' से सहमत हूँ।';

  @override
  String get authLegalUnavailable => 'यह पेज अभी नहीं खुल पाया।';

  @override
  String get otpTitle => 'कोड दर्ज करें';

  @override
  String otpSentTo(String phone) {
    return '$phone पर भेजा गया';
  }

  @override
  String get otpChangeNumber => 'बदलें';

  @override
  String get otpVerify => 'सत्यापित करें';

  @override
  String otpResendIn(int seconds) {
    return '$seconds सेकंड में दोबारा भेजें';
  }

  @override
  String otpDevMode(String code) {
    return 'डेव मोड — कोड है $code';
  }

  @override
  String get callAudio => 'ऑडियो';

  @override
  String get callEarpiece => 'फ़ोन';

  @override
  String get callWiredHeadset => 'हेडसेट';

  @override
  String get callBluetooth => 'ब्लूटूथ';

  @override
  String get chatMute => 'सूचनाएँ बंद करें';

  @override
  String get chatUnmute => 'सूचनाएँ चालू करें';

  @override
  String get chatArchive => 'चैट संग्रहित करें';

  @override
  String get chatUnarchive => 'संग्रह से निकालें';

  @override
  String get chatArchivedTitle => 'संग्रहित';

  @override
  String chatArchivedRow(int count) {
    return 'संग्रहित ($count)';
  }

  @override
  String chatBlock(String name) {
    return '$name को ब्लॉक करें';
  }

  @override
  String chatUnblock(String name) {
    return '$name को अनब्लॉक करें';
  }

  @override
  String chatBlockConfirmTitle(String name) {
    return '$name को ब्लॉक करें?';
  }

  @override
  String get chatBlockConfirmYes => 'ब्लॉक करें';

  @override
  String chatBlockedByMe(String name) {
    return 'आपने $name को ब्लॉक किया है।';
  }

  @override
  String get chatBlockedByThem => 'इस बातचीत में संदेश बंद हैं।';

  @override
  String get chatMoreOptions => 'और विकल्प';

  @override
  String chatBlockConfirmBody(String name) {
    return 'यहाँ आप दोनों संदेश नहीं भेज पाएँगे, और अनब्लॉक करने तक $name आपसे परामर्श बुक नहीं कर पाएँगे।';
  }

  @override
  String get sessionChat => 'चैट';

  @override
  String get sessionVoice => 'वॉइस कॉल';

  @override
  String get sessionVideo => 'वीडियो कॉल';

  @override
  String roomLiveNow(String session) {
    return '$session चल रही है';
  }

  @override
  String astroEarnedSoFar(String amount) {
    return 'अब तक $amount कमाए';
  }

  @override
  String astroEndedEarned(String amount, int minutes) {
    return 'आपने $amount कमाए · $minutes मिनट';
  }

  @override
  String astroCustomerRated(String name, int rating) {
    return '$name ने इस सत्र को $rating/5 रेटिंग दी';
  }

  @override
  String get astroNotRatedYet => 'अभी रेटिंग नहीं मिली';

  @override
  String astroRequestInRoom(String name, String session) {
    return '$name $session के लिए अनुरोध कर रहे हैं';
  }

  @override
  String astroThreadClosed(String name) {
    return 'परामर्श समाप्त। $name कभी भी नया परामर्श शुरू कर सकते हैं।';
  }

  @override
  String sysRequested(String session) {
    return '$session का अनुरोध';
  }

  @override
  String get sysAccepted => 'आपने कॉल उठाई · कनेक्ट हो रहा है';

  @override
  String sysStarted(String session) {
    return '$session शुरू हुई';
  }

  @override
  String sysEnded(String session, int minutes) {
    return '$session समाप्त · $minutes मिनट';
  }

  @override
  String sysEndedPlain(String session) {
    return '$session समाप्त';
  }

  @override
  String get sysRejected => 'आपने अनुरोध अस्वीकार किया';

  @override
  String sysCancelled(String name) {
    return '$name ने अनुरोध रद्द किया';
  }

  @override
  String get sysExpired => 'समय पर जवाब नहीं दिया गया';

  @override
  String sysNoShow(String session) {
    return '$session कनेक्ट नहीं हुई';
  }

  @override
  String sysEndingSoon(String name) {
    return '$name का बैलेंस कम हो रहा है';
  }

  @override
  String get presenceOnBreak => 'ब्रेक पर हैं';

  @override
  String get presenceOnBreakHint =>
      'ब्रेक खत्म होते ही आप अपने आप ऑनलाइन हो जाएँगे';

  @override
  String clubTitle(String club) {
    return 'आप $club क्लब में हैं';
  }

  @override
  String get clubTitleNone => 'आपका पहला क्लब बस पास ही है';

  @override
  String clubProjection(String amount) {
    return 'इस रफ़्तार से इस महीने $amount';
  }

  @override
  String clubNeedToday(String amount, String club) {
    return '$club क्लब की रफ़्तार बनाए रखने के लिए आज $amount और कमाएँ।';
  }

  @override
  String clubOnTrack(String club) {
    return 'आज का लक्ष्य पूरा — अगला $club क्लब है। ऐसे ही चलते रहें।';
  }

  @override
  String get clubTop => 'आप सबसे ऊँचे क्लब में हैं। शानदार!';

  @override
  String get todayTitle => 'आज की कमाई';

  @override
  String get todaySub => 'प्लेटफ़ॉर्म शुल्क के बाद';

  @override
  String get todayHide => 'राशि छिपाएँ';

  @override
  String get todayShow => 'राशि दिखाएँ';

  @override
  String get todayViewEarnings => 'कमाई देखें';

  @override
  String get todaySessions => 'सेशन';

  @override
  String get todayTalkTime => 'बातचीत';

  @override
  String get todayOnline => 'ऑनलाइन';

  @override
  String scoreTitle(int days) {
    return 'पिछले $days दिन';
  }

  @override
  String scoreUpdated(String time) {
    return 'अपडेट $time';
  }

  @override
  String get scoreOpen => 'परफ़ॉर्मेंस डैशबोर्ड खोलें';

  @override
  String get perfOnlineShort => 'रोज़\nऑनलाइन';

  @override
  String get perfSessionShort => 'औसत\nसेशन';

  @override
  String get perfFirstRepeatShort => 'नए ग्राहक\nलौटे';

  @override
  String get perfLoyalShort => 'वफ़ादार\nग्राहक';

  @override
  String perfHoursMinutes(int h, int m) {
    return '$h घं $m मि';
  }

  @override
  String perfMinutesSeconds(int m, int s) {
    return '$m मि $s से';
  }

  @override
  String perfSeconds(int s) {
    return '$s से';
  }

  @override
  String perfHours(int h) {
    return '$h घं';
  }

  @override
  String perfMinutes(int m) {
    return '$m मि';
  }

  @override
  String get breakTitle => 'ब्रेक लें';

  @override
  String breakLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आज $count ब्रेक बचे हैं',
      one: 'आज 1 ब्रेक बचा है',
    );
    return '$_temp0';
  }

  @override
  String get breakNoneLeft => 'आज के ब्रेक खत्म हो गए';

  @override
  String get breakButton => 'ब्रेक लें';

  @override
  String get breakSheetTitle => 'कितनी देर चाहिए?';

  @override
  String get breakInfo =>
      'ब्रेक के दौरान ग्राहक आपसे संपर्क नहीं कर पाएँगे। ब्रेक खत्म होते ही आप अपने आप ऑनलाइन हो जाएँगे — कुछ चालू करने की ज़रूरत नहीं।';

  @override
  String breakMinutes(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String get breakStart => 'ब्रेक शुरू करें';

  @override
  String get breakOnTitle => 'ब्रेक पर हैं';

  @override
  String breakBackIn(String time) {
    return '$time में वापस ऑनलाइन';
  }

  @override
  String get breakResume => 'मैं वापस हूँ';

  @override
  String get loyalTitle => 'वफ़ादार ग्राहक';

  @override
  String loyalBody(int days, int minutes) {
    return 'वे ग्राहक जो पिछले $days दिनों में लौटे और आपके साथ $minutes+ मिनट बिताए।';
  }

  @override
  String get loyalWinBack => 'देखें कौन लौटकर नहीं आया';

  @override
  String get dashTools => 'टूल्स';

  @override
  String get dashActionPerformance => 'परफ़ॉर्मेंस';

  @override
  String get dashActionWinBack => 'ग्राहक वापसी';

  @override
  String get dashActionChats => 'चैट हिस्ट्री';

  @override
  String get dashActionRequests => 'अनुरोध';

  @override
  String get dashActionBoost => 'प्रोफ़ाइल बूस्ट';

  @override
  String get dashActionAlerts => 'सूचनाएँ';

  @override
  String get perfTitle => 'परफ़ॉर्मेंस';

  @override
  String perfSubtitle(int days) {
    return 'पिछले $days दिन, उससे पहले के $days दिनों की तुलना में।';
  }

  @override
  String get perfFocusTitle => 'किस पर ध्यान दें';

  @override
  String get perfLegendLow => 'सुधार चाहिए';

  @override
  String get perfLegendMid => 'ठीक-ठाक';

  @override
  String get perfLegendGood => 'अच्छा';

  @override
  String get perfVerdictLow => 'सुधार चाहिए';

  @override
  String get perfVerdictMid => 'बस थोड़ा और';

  @override
  String get perfVerdictGood => 'बढ़िया चल रहा है';

  @override
  String get perfVerdictNone => 'अभी पर्याप्त डेटा नहीं';

  @override
  String get perfFirstRepeat => 'नए ग्राहकों की वापसी';

  @override
  String get perfTotalRepeat => 'कुल वापसी';

  @override
  String get perfAvgSession => 'औसत सेशन';

  @override
  String get perfOnlineTime => 'औसत ऑनलाइन समय';

  @override
  String get perfMissed => 'छूटे हुए अनुरोध';

  @override
  String get perfFirstRepeatAbout =>
      'इस अवधि में पहली बार आपसे परामर्श लेने वाले ग्राहकों में से कितने दोबारा सेशन के लिए लौटे।\n\nउदाहरण: 10 नए ग्राहक, उनमें से 4 लौटे — यानी 40%।';

  @override
  String get perfTotalRepeatAbout =>
      'इस अवधि में आपने जिन भी ग्राहकों से बात की — नए हों या पुराने — उनमें से कितने आपसे एक से ज़्यादा बार परामर्श ले चुके हैं।\n\nउदाहरण: 20 ग्राहक, उनमें से 9 पहले भी आए थे या लौटे — यानी 45%।';

  @override
  String get perfAvgSessionAbout =>
      'इस अवधि का कुल बिल किया गया समय, सेशन की संख्या से भाग देकर। लंबे सेशन का मतलब अक्सर यह होता है कि ग्राहक को लगा उसकी बात सुनी गई।\n\nउदाहरण: 10 सेशन में 120 मिनट — हर सेशन 12 मिनट।';

  @override
  String get perfOnlineTimeAbout =>
      'आप रोज़ औसतन कितनी देर उपलब्ध रहे — ऑनलाइन या सेशन में। ब्रेक और ऑफ़लाइन समय नहीं गिना जाता। हम रोज़ कम से कम छह घंटे की सलाह देते हैं: ग्राहक उन्हीं ज्योतिषियों के पास लौटते हैं जो उन्हें मिल जाते हैं।';

  @override
  String get perfMissedAbout =>
      'वे अनुरोध जिनका जवाब देने से पहले समय खत्म हो गया, और वे जिन्हें आपने अस्वीकार किया। ग्राहक द्वारा रद्द किए गए अनुरोध नहीं गिने जाते। अगर थोड़ी देर हटना हो, तो अनुरोध बजते छोड़ने के बजाय ब्रेक लें।';

  @override
  String get perfHowCalculated => 'यह कैसे गिना जाता है';

  @override
  String get perfShowLess => 'कम दिखाएँ';

  @override
  String get perfNoChange => 'पिछली अवधि जैसा ही';

  @override
  String perfDeltaUp(String amount) {
    return 'पिछली अवधि से $amount ज़्यादा';
  }

  @override
  String perfDeltaDown(String amount) {
    return 'पिछली अवधि से $amount कम';
  }

  @override
  String get perfOnlineChart => 'रोज़ के ऑनलाइन घंटे';

  @override
  String perfGoalLine(int hours) {
    return '$hours घं लक्ष्य';
  }

  @override
  String perfMissedUnanswered(int count) {
    return 'समय खत्म · $count';
  }

  @override
  String perfMissedDeclined(int count) {
    return 'अस्वीकार · $count';
  }

  @override
  String get perfRatings => 'रेटिंग';

  @override
  String get perfRatingsAbout =>
      'आपसे परामर्श लेने वाले ग्राहकों की प्रकाशित रेटिंग का अब तक का औसत।';

  @override
  String get perfRatingOverall => 'कुल मिलाकर';

  @override
  String perfRatingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रेटिंग',
      one: '1 रेटिंग',
    );
    return '$_temp0';
  }

  @override
  String get perfNoRatings => 'अभी कोई रेटिंग नहीं';

  @override
  String get perfTipOnline =>
      'ज़्यादा देर ऑनलाइन रहना सबसे तेज़ असर करेगा — ग्राहक उसी के पास लौटते हैं जो उन्हें मिल जाए।';

  @override
  String get perfTipSession =>
      'सेशन थोड़े लंबे करें: समाप्त करने से पहले एक और सवाल पूछ लें।';

  @override
  String get perfTipFirstRepeat =>
      'पहली बार आए ग्राहकों को लौटने की वजह दें — बताएँ कि अगली बार क्या देखेंगे।';

  @override
  String get perfTipTotalRepeat =>
      'आपके पुराने ग्राहक कम हो रहे हैं। देखें कौन नहीं लौटा और उनके आने के समय ऑनलाइन रहें।';

  @override
  String get perfTipMissed =>
      'बहुत से अनुरोध छूट रहे हैं। समय खत्म होने से पहले जवाब दें, या हटना हो तो ब्रेक लें।';

  @override
  String get winBackTitle => 'ग्राहक वापसी';

  @override
  String winBackSubtitle(int days) {
    return 'वे लौटने वाले ग्राहक जिनसे $days+ दिनों से बात नहीं हुई। थ्रेड खोलकर देखें कि बात कहाँ रुकी थी।';
  }

  @override
  String winBackTile(int sessions, int minutes) {
    return '$sessions सेशन · साथ में $minutes मिनट';
  }

  @override
  String winBackLast(String time) {
    return 'पिछला सेशन $time';
  }

  @override
  String get winBackCustomer => 'ग्राहक';

  @override
  String get winBackEmptyTitle => 'कोई ग्राहक दूर नहीं हुआ';

  @override
  String get winBackEmptyBody =>
      'जो लौटने वाले ग्राहक आना बंद कर देंगे, वे यहाँ दिखेंगे।';

  @override
  String get dashActionWaitlist => 'वेटलिस्ट';

  @override
  String get dashActionCalls => 'कॉल हिस्ट्री';

  @override
  String get dashActionRemedies => 'उपाय';

  @override
  String get dashActionSounds => 'ध्वनि';

  @override
  String get waitlistTitle => 'वेटलिस्ट';

  @override
  String get waitlistSubtitle =>
      'आपका इंतज़ार कर रहे ग्राहक, सबसे पहले आने वाले ऊपर। सेशन खत्म होते ही अगले व्यक्ति को बताया जाता है कि उनकी बारी है — या आप खुद किसी को बुला सकते हैं।';

  @override
  String get waitlistEmptyTitle => 'कोई इंतज़ार में नहीं है';

  @override
  String get waitlistEmptyBody =>
      'जब आप सेशन में हों और ग्राहक आपसे जुड़ना चाहें, तो वे आपकी वेटलिस्ट में शामिल हो सकते हैं। वे यहाँ दिखेंगे।';

  @override
  String get waitlistInvite => 'बुलाएँ';

  @override
  String waitlistInvited(String name) {
    return '$name को बता दिया गया है कि उनकी बारी है';
  }

  @override
  String waitlistInvitedLeft(String time) {
    return 'बुलाया गया · जुड़ने के लिए $time';
  }

  @override
  String waitlistWaiting(String time) {
    return '$time से इंतज़ार में';
  }

  @override
  String get waitlistNew => 'नए ग्राहक';

  @override
  String waitlistRegular(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आपके साथ $count सेशन',
      one: 'आपके साथ 1 सेशन',
    );
    return '$_temp0';
  }

  @override
  String get waitlistRemove => 'वेटलिस्ट से हटाएँ';

  @override
  String waitlistRemoveTitle(String name) {
    return '$name को हटाएँ?';
  }

  @override
  String get waitlistRemoveBody =>
      'उनकी बारी चली जाएगी और उन्हें बताया जाएगा कि आप अभी उन्हें नहीं ले सकते।';

  @override
  String get callsTitle => 'कॉल हिस्ट्री';

  @override
  String get callsFilterAll => 'सभी';

  @override
  String get callsFilterCompleted => 'पूरी हुईं';

  @override
  String get callsFilterMissed => 'छूटी हुईं';

  @override
  String get callsStatCompleted => 'पूरी हुईं';

  @override
  String get callsStatTalkTime => 'बातचीत';

  @override
  String get callsStatMissed => 'छूटी हुईं';

  @override
  String get callsEmptyTitle => 'अभी कोई कॉल नहीं';

  @override
  String get callsEmptyBody =>
      'ग्राहकों के साथ आपकी वॉइस और वीडियो कॉल यहाँ दिखेंगी।';

  @override
  String get callsEmptyFilter => 'यहाँ कुछ नहीं है';

  @override
  String get remediesTitle => 'उपाय';

  @override
  String get remediesSubtitle =>
      'स्टोर से रत्न, रुद्राक्ष, पूजा और अन्य चीज़ें, जो आपने अपने ग्राहकों को सुझाई हैं।';

  @override
  String get remediesSuggest => 'उपाय सुझाएँ';

  @override
  String remediesSummary(int sent, int bought) {
    return '$sent सुझाए · $bought खरीदे गए';
  }

  @override
  String remediesCommission(String percent) {
    return 'जब ग्राहक आपका सुझाया उपाय खरीदता है, तो आपको $percent मिलता है।';
  }

  @override
  String get remediesEmptyTitle => 'अभी तक कोई उपाय नहीं सुझाया';

  @override
  String get remediesEmptyBody =>
      'परामर्श के बाद स्टोर से कोई प्रोडक्ट सुझाएँ। ग्राहक को वह उनके ऐप में मिलता है, और खरीदने पर आपको कमीशन मिलता है।';

  @override
  String get remedyStatusSent => 'भेजा गया';

  @override
  String get remedyStatusViewed => 'देखा गया';

  @override
  String get remedyStatusPurchased => 'खरीदा गया';

  @override
  String get remedyStatusExpired => 'समाप्त';

  @override
  String remedyFor(String name, String time) {
    return '$name के लिए · $time';
  }

  @override
  String get remedySuggestTitle => 'उपाय सुझाएँ';

  @override
  String remedySuggestFor(String name) {
    return '$name के लिए';
  }

  @override
  String get remedyStepCustomer => 'किसके लिए?';

  @override
  String get remedyStepProduct => 'उपाय चुनें';

  @override
  String get remedyStepNote => 'इसे कैसे इस्तेमाल करें?';

  @override
  String get remedySearchHint => 'रत्न, रुद्राक्ष, पूजा खोजें…';

  @override
  String get remedyNoteHint => 'उदाहरण: शनिवार सुबह अनामिका उँगली में पहनें।';

  @override
  String get remedyNoProducts => 'इस खोज से कोई प्रोडक्ट नहीं मिला।';

  @override
  String get remedyNoCustomers =>
      'आप उन्हीं ग्राहकों को उपाय सुझा सकते हैं जिनसे परामर्श हुआ है। अभी कोई नहीं।';

  @override
  String get remedySend => 'सुझाव भेजें';

  @override
  String get remedySent => 'सुझाव भेज दिया गया';

  @override
  String get remedyDisclosure =>
      'ग्राहक इसे आपकी सलाह के रूप में देखता है और फ़ैसला खुद करता है। वही सुझाएँ जो कुंडली के हिसाब से ज़रूरी हो।';

  @override
  String get toolsTitle => 'सभी टूल्स';

  @override
  String get toolsGroupWork => 'आपका काम';

  @override
  String get toolsGroupCustomers => 'आपके ग्राहक';

  @override
  String get toolsGroupGrow => 'आगे बढ़ें';

  @override
  String get toolsGroupSchedule => 'समय और कमाई';

  @override
  String get toolsGroupHelp => 'अपडेट और सहायता';

  @override
  String get wsCantOpen => 'इस फ़ोन पर यह नहीं खुल सका';

  @override
  String get wsRemove => 'हटाएँ';

  @override
  String get wsNew => 'नया';

  @override
  String get wsReadMore => 'और पढ़ें';

  @override
  String get wsAnnouncements => 'घोषणाएँ';

  @override
  String get wsAnnouncementsEmpty => 'अभी कोई नई घोषणा नहीं';

  @override
  String get wsAnnouncementsEmptyBody =>
      'TalkAcharya की नीति में बदलाव, त्योहारों का समय और नई सुविधाएँ यहाँ दिखेंगी।';

  @override
  String get wsTraining => 'ट्रेनिंग';

  @override
  String get wsTrainingEmpty => 'अभी कोई वीडियो नहीं';

  @override
  String get wsTrainingEmptyBody => 'ट्रेनिंग वीडियो जुड़ते ही यहाँ दिखेंगे।';

  @override
  String get wsFavourites => 'पसंदीदा';

  @override
  String get wsFavouritesSubtitle =>
      'आपके चुने हुए ग्राहक, और उनके बारे में नोट जो सिर्फ़ आप देख सकते हैं।';

  @override
  String get wsFavouritesEmpty => 'अभी कोई पसंदीदा नहीं';

  @override
  String get wsFavouritesEmptyBody =>
      'किसी ग्राहक की चैट खोलें और मेनू से \"पसंदीदा में जोड़ें\" चुनें।';

  @override
  String get wsAddFavourite => 'पसंदीदा में जोड़ें';

  @override
  String wsFavouriteAdded(String name) {
    return '$name पसंदीदा में जुड़ गए';
  }

  @override
  String get wsUnfavourite => 'पसंदीदा से हटाएँ';

  @override
  String get wsEditNote => 'नोट बदलें';

  @override
  String wsNoteTitle(String name) {
    return '$name के बारे में नोट';
  }

  @override
  String get wsNoteHint =>
      'यह सिर्फ़ आपको दिखता है। उदाहरण: करियर का सवाल, दिवाली के बाद फिर बात करनी है।';

  @override
  String get wsCommunity => 'मेरी कम्युनिटी';

  @override
  String get wsCommunitySubtitle =>
      'आपको फ़ॉलो करने वाले लोग। आपके ऑनलाइन या लाइव आने पर इन्हें सूचना मिलती है।';

  @override
  String get wsFollowers => 'फ़ॉलोअर';

  @override
  String get wsNewThisWeek => 'इस हफ़्ते नए';

  @override
  String wsFollowingSince(String time) {
    return '$time जुड़े';
  }

  @override
  String get wsCommunityEmpty => 'अभी कोई फ़ॉलोअर नहीं';

  @override
  String get wsCommunityEmptyBody =>
      'ग्राहक आपकी प्रोफ़ाइल से या सेशन के बाद आपको फ़ॉलो कर सकते हैं। लाइव जाना सबसे तेज़ तरीका है।';

  @override
  String get wsReferral => 'रेफ़र करें, कमाएँ';

  @override
  String wsReferralPitch(String reward, String gift) {
    return 'आपके कोड से जुड़ने वाले हर नए ग्राहक पर $reward कमाएँ। उन्हें $gift मिलते हैं।';
  }

  @override
  String get wsCodeCopied => 'कोड कॉपी हो गया';

  @override
  String get wsShareInvite => 'निमंत्रण भेजें';

  @override
  String wsReferralShare(String code, String gift, String link) {
    return 'TalkAcharya पर मुझसे परामर्श लें। साइन अप करते समय मेरा कोड $code डालें और अपने वॉलेट में $gift पाएँ। $link';
  }

  @override
  String get wsReferralJoined => 'आपके कोड से जुड़े';

  @override
  String get wsReferralEarned => 'कमाए';

  @override
  String get wsReferralHow =>
      'जिसे आपने बुलाया, उसका पहला भुगतान वाला परामर्श पूरा होते ही इनाम आपके पेआउट में जुड़ जाता है।';

  @override
  String get wsReferralPending => 'जुड़ गए';

  @override
  String get wsReferralRewarded => 'इनाम मिला';

  @override
  String get wsReferralVoid => 'गिना नहीं गया';

  @override
  String get wsGallery => 'फ़ोटो';

  @override
  String get wsGallerySubtitle =>
      'वे तस्वीरें जो ग्राहक आपकी प्रोफ़ाइल पर देखते हैं।';

  @override
  String wsGalleryCount(int count, int max) {
    return '$max में से $count फ़ोटो';
  }

  @override
  String get wsAddPhoto => 'फ़ोटो जोड़ें';

  @override
  String get wsPhotoRemoveTitle => 'यह फ़ोटो हटाएँ?';

  @override
  String get wsGalleryRules =>
      'अपनी ही तस्वीरें लगाएँ: काम करते हुए, आपके प्रमाणपत्र, आपकी करवाई पूजाएँ। तस्वीर में फ़ोन नंबर या कोई संपर्क जानकारी न हो।';

  @override
  String get wsFeedback => 'सहायता';

  @override
  String get wsFeedbackSubtitle =>
      'हमारी टीम को लिखें — दर में बदलाव, कोई समस्या, कोई सुझाव। हम हर संदेश पढ़ते हैं और यहीं जवाब देते हैं।';

  @override
  String get wsFeedbackBug => 'कुछ ठीक नहीं चल रहा';

  @override
  String get wsFeedbackSuggestion => 'सुझाव';

  @override
  String get wsFeedbackPayments => 'भुगतान';

  @override
  String get wsFeedbackCustomers => 'ग्राहक';

  @override
  String get wsFeedbackOther => 'अन्य';

  @override
  String get wsFeedbackHint => 'क्या हुआ, और आप क्या चाहते थे?';

  @override
  String get wsFeedbackSend => 'फ़ीडबैक भेजें';

  @override
  String get wsFeedbackTooShort => 'कृपया थोड़ा और लिखें ताकि हम मदद कर सकें।';

  @override
  String get wsFeedbackSent => 'धन्यवाद — भेज दिया गया';

  @override
  String get wsFeedbackEarlier => 'आपने जो भेजा';

  @override
  String get wsFeedbackReply => 'TalkAcharya का जवाब';

  @override
  String get wsReplies => 'त्वरित उत्तर';

  @override
  String get wsRepliesSubtitle =>
      'वे संदेश जो आप अक्सर भेजते हैं, हर चैट में एक टैप पर। सबसे ज़्यादा इस्तेमाल वाले ऊपर आते हैं।';

  @override
  String get wsRepliesEmpty => 'अभी कोई त्वरित उत्तर नहीं';

  @override
  String get wsReplyNew => 'नया त्वरित उत्तर';

  @override
  String get wsReplyHint => 'नमस्ते! कृपया अपनी जन्म तिथि, समय और स्थान बताएँ।';

  @override
  String wsReplyUsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बार इस्तेमाल',
      one: '1 बार इस्तेमाल',
    );
    return '$_temp0';
  }

  @override
  String get wsCalendar => 'कैलेंडर';

  @override
  String get wsCalendarSubtitle =>
      'अगले दो हफ़्तों के आपके काम के घंटे और तय किए गए लाइव।';

  @override
  String get wsCalendarWorking => 'काम के घंटे';

  @override
  String wsCalendarLiveAt(String time) {
    return '$time बजे लाइव';
  }

  @override
  String get wsCalendarDayOff => 'छुट्टी';

  @override
  String get wsCalendarDayOffBody => 'इस दिन के लिए काम के घंटे तय नहीं हैं।';

  @override
  String get wsCalendarNoHours => 'कोई तय समय नहीं';

  @override
  String get wsCalendarNoHoursBody =>
      'आपने काम के घंटे तय नहीं किए हैं, इसलिए आप जब भी ऑनलाइन हों ग्राहक आपसे जुड़ सकते हैं।';

  @override
  String get wsCalendarEdit => 'काम के घंटे बदलें';

  @override
  String get wsCalendarNote =>
      'काम के घंटों के बाहर, ऐप खुला होने पर भी आप \'दूर\' दिखते हैं।';

  @override
  String get wsHelpline => 'हेल्पलाइन';

  @override
  String get wsHelpWhatsapp => 'WhatsApp करें';

  @override
  String get wsHelpEmail => 'ईमेल करें';

  @override
  String get wsHelpCentre => 'सहायता केंद्र';

  @override
  String get wsHelpCentreSub => 'आम सवालों के जवाब';

  @override
  String get wsHelpNone => 'सहायता की संपर्क जानकारी अभी उपलब्ध नहीं है।';

  @override
  String get wsPhotoPending => 'समीक्षा में';

  @override
  String get wsPhotoRejected => 'स्वीकृत नहीं\nकारण के लिए टैप करें';

  @override
  String get wsGalleryReviewed =>
      'नई फ़ोटो ग्राहकों को दिखने से पहले जाँची जाती हैं। इसमें आमतौर पर एक दिन लगता है।';

  @override
  String get ccTool => 'कुंडली';

  @override
  String get ccTitle => 'कुंडली';

  @override
  String get ccSubtitle =>
      'वे कुंडलियाँ जो आप खुद बनाते हैं — कोई मिलने आया, फ़ोन का ग्राहक, परिवार। ये सिर्फ़ आपको दिखती हैं।';

  @override
  String get ccNew => 'नई कुंडली';

  @override
  String get ccEmpty => 'अभी कोई कुंडली नहीं';

  @override
  String get ccEmptyBody =>
      'किसी के जन्म का विवरण जोड़ें और उनकी पूरी कुंडली देखें: चार्ट, दशा, योग, दोष और बहुत कुछ।';

  @override
  String ccMoonSign(String sign) {
    return 'चंद्र राशि $sign';
  }

  @override
  String ccDeleteTitle(String name) {
    return '$name को हटाएँ?';
  }

  @override
  String get ccDeleteBody =>
      'उनकी कुंडली आपकी सूची से हट जाएगी। इससे किए गए मिलान भी हट जाएँगे।';

  @override
  String get ccName => 'नाम';

  @override
  String get ccMale => 'पुरुष';

  @override
  String get ccFemale => 'महिला';

  @override
  String get ccOther => 'अन्य';

  @override
  String get ccBirthDate => 'जन्म तिथि';

  @override
  String get ccBirthTime => 'जन्म समय';

  @override
  String get ccTimeUnknown => 'जन्म समय पता नहीं';

  @override
  String get ccTimeUnknownHint =>
      'इसके बिना लग्न और भावों पर भरोसा नहीं किया जा सकता; ग्रह और चंद्र राशि फिर भी सही रहते हैं।';

  @override
  String get ccBirthPlace => 'जन्म स्थान';

  @override
  String get ccSave => 'कुंडली बनाएँ';

  @override
  String get mmTitle => 'कुंडली मिलान';

  @override
  String get mmSubtitle => 'आपकी सहेजी हुई दो कुंडलियों के बीच गुण मिलान।';

  @override
  String get mmBoy => 'वर';

  @override
  String get mmGirl => 'कन्या';

  @override
  String get mmRun => 'कुंडली मिलाएँ';

  @override
  String get mmRecent => 'हाल के मिलान';

  @override
  String get mmNeedTwo => 'पहले दो कुंडलियाँ जोड़ें';

  @override
  String get mmNeedTwoBody =>
      'मिलान दो सहेजी हुई कुंडलियों की तुलना करता है। शुरू करने के लिए वर और कन्या का जन्म विवरण जोड़ें।';

  @override
  String get remediesTabStore => 'स्टोर से';

  @override
  String get remediesTabFree => 'मुफ़्त उपाय';

  @override
  String get adviceTitle => 'मुफ़्त उपाय बताएँ';

  @override
  String get adviceSubtitle =>
      'कोई मंत्र, व्रत, दान — ऐसा उपाय जिसे करने में उनका कुछ खर्च न हो।';

  @override
  String get adviceListSubtitle =>
      'आपके बताए वे उपाय जिन्हें करने में कुछ खर्च नहीं होता। हर उपाय ग्राहक को उनकी चैट में भेजा गया।';

  @override
  String get adviceEmptyTitle => 'अभी कोई मुफ़्त उपाय नहीं';

  @override
  String get adviceEmptyBody =>
      'परामर्श के बाद कोई मंत्र, व्रत या दान बताएँ। यह ग्राहक को संदेश के रूप में मिलता है जिसे वे रख सकते हैं।';

  @override
  String get adviceStepLibrary => 'लाइब्रेरी से चुनें';

  @override
  String get adviceStepWrite => 'या खुद लिखें';

  @override
  String get adviceLibraryEmpty =>
      'इसके लिए लाइब्रेरी में अभी कुछ नहीं है — नीचे खुद लिखें।';

  @override
  String get adviceFieldTitle => 'उपाय';

  @override
  String get adviceFieldBody => 'कैसे करना है';

  @override
  String get adviceHowSent =>
      'यह ग्राहक को आपकी चैट में संदेश के रूप में जाता है, इसलिए चैट खुली होनी चाहिए: सेशन के दौरान, या उसके बाद के फ़ॉलो-अप समय में।';

  @override
  String get adviceSend => 'उपाय भेजें';

  @override
  String get adviceSent => 'उपाय भेज दिया गया';

  @override
  String get adviceCatMantra => 'मंत्र';

  @override
  String get adviceCatStotra => 'स्तोत्र';

  @override
  String get adviceCatDaan => 'दान';

  @override
  String get adviceCatVrat => 'व्रत';

  @override
  String get adviceCatPuja => 'पूजा';

  @override
  String get adviceCatLifestyle => 'जीवनशैली';

  @override
  String get poojaTool => 'मंदिर पूजा';

  @override
  String get poojaBookingsTool => 'मेरी बुकिंग';

  @override
  String get poojaCalendarTitle => 'मंदिर पूजा';

  @override
  String get poojaCalendarSubtitle =>
      'बुकिंग के लिए खुली पूजाएँ, सबसे नज़दीकी पहले। किसी ग्राहक को सुझाएँ — उनके बुक करने पर आपको कमीशन मिलता है।';

  @override
  String get poojaCalendarEmpty => 'अभी कोई पूजा तय नहीं';

  @override
  String get poojaCalendarEmptyBody =>
      'जब साझेदार मंदिर बुकिंग के लिए तारीखें खोलेंगे, वे यहाँ दिखेंगी।';

  @override
  String poojaFrom(String price) {
    return '$price से';
  }

  @override
  String poojaSeatsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जगहें बचीं',
      one: '1 जगह बची',
    );
    return '$_temp0';
  }

  @override
  String get poojaSuggest => 'ग्राहक को सुझाएँ';

  @override
  String get poojaBookingsTitle => 'मेरी बुकिंग';

  @override
  String get poojaBookingsSubtitle =>
      'आपके सुझाव पर ग्राहकों की बुक की हुई पूजाएँ, और हर एक की स्थिति।';

  @override
  String get poojaBookingsEmpty => 'अभी कोई बुकिंग नहीं';

  @override
  String get poojaBookingsEmptyBody =>
      'जब कोई ग्राहक आपकी सुझाई पूजा बुक करेगा, वह यहाँ दिखेगी।';

  @override
  String get poojaStatusPending => 'भुगतान बाकी';

  @override
  String get poojaStatusConfirmed => 'बुक हो गई';

  @override
  String get poojaStatusPerformed => 'संपन्न';

  @override
  String get poojaStatusDone => 'वीडियो भेजा गया';

  @override
  String get poojaStatusCancelled => 'रद्द';

  @override
  String get poojaNextDate => 'अगली उपलब्ध तारीख';

  @override
  String get offerTitle => 'ऑफ़र';

  @override
  String get offerSubtitle =>
      'ग्राहकों को लाने के लिए कुछ समय के लिए अपने रेट पर छूट दें।';

  @override
  String get offerPickPercent => 'छूट';

  @override
  String get offerPickDuration => 'कितनी देर चलेगा';

  @override
  String get offerPickAudience => 'किसे मिलेगा';

  @override
  String get offerPickChannels => 'किन सेशन पर';

  @override
  String get offerChannelsHint =>
      'कुछ न चुनें तो चैट, वॉइस और वीडियो तीनों पर लागू होगा।';

  @override
  String offerPercentOff(int percent) {
    return '$percent% छूट';
  }

  @override
  String offerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घंटे',
      one: '1 घंटा',
    );
    return '$_temp0';
  }

  @override
  String offerDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन',
      one: '1 दिन',
    );
    return '$_temp0';
  }

  @override
  String get offerAudienceAll => 'सभी';

  @override
  String get offerAudienceNew => 'नए ग्राहक';

  @override
  String get offerAllChannels => 'सभी सेशन';

  @override
  String get offerChannelChat => 'चैट';

  @override
  String get offerChannelVoice => 'वॉइस';

  @override
  String get offerChannelVideo => 'वीडियो';

  @override
  String get offerWhoPays =>
      'छूट आपके रेट से जाती है: ऑफ़र चलने तक सेशन कम कीमत पर बिल होते हैं और आपकी कमाई उसी हिसाब से होती है। ग्राहकों को ऑफ़र आपकी प्रोफ़ाइल पर दिखता है।';

  @override
  String get offerStart => 'ऑफ़र शुरू करें';

  @override
  String get offerStarted => 'आपका ऑफ़र चालू हो गया';

  @override
  String get offerLiveBadge => 'अभी चालू';

  @override
  String offerEndsAt(String when) {
    return '$when को खत्म';
  }

  @override
  String get offerSessions => 'सेशन';

  @override
  String get offerEarned => 'कमाई';

  @override
  String offerSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेशन',
      one: '1 सेशन',
    );
    return '$_temp0';
  }

  @override
  String get offerEnd => 'ऑफ़र बंद करें';

  @override
  String get offerEndTitle => 'यह ऑफ़र अभी बंद करें?';

  @override
  String get offerEndBody =>
      'नए सेशन आपके सामान्य रेट पर होंगे। पहले से बुक हुए सेशन ऑफ़र की कीमत पर ही रहेंगे।';

  @override
  String get offerEarlier => 'पिछले ऑफ़र';

  @override
  String get offerOffTitle => 'ऑफ़र अभी बंद हैं';

  @override
  String get offerOffBody => 'ऑफ़र फ़िलहाल बंद हैं। बाद में देखें।';

  @override
  String get perfPromoTitle => 'वेलकम ऑफ़र वाले ग्राहक';

  @override
  String get perfPromoBody =>
      'प्लेटफ़ॉर्म के वेलकम ऑफ़र पर आए नए ग्राहक। इन सेशन के लिए आपको पूरा रेट मिलता है।';

  @override
  String get perfPromoSessions => 'सेशन';

  @override
  String get perfPromoRating => 'उनकी रेटिंग';

  @override
  String perfPromoRepeat(int returned, int customers) {
    return 'वापस आए ($customers में से $returned)';
  }

  @override
  String get callSetupTitle => 'लॉक फ़ोन पर कॉल की घंटी';

  @override
  String get callSetupSubtitle =>
      'पक्का करें कि स्क्रीन बंद होने पर भी कंसल्टेशन कॉल इस फ़ोन पर बजे।';

  @override
  String get callSetupMenuSub =>
      'देखें कि स्क्रीन बंद होने पर कॉल आपको मिलती है';

  @override
  String get callSetupReady =>
      'यह फ़ोन कंसल्टेशन के लिए तैयार है — लॉक होने पर भी बजेगा।';

  @override
  String get callSetupNotReady =>
      'स्क्रीन बंद होने पर कॉल शायद इस फ़ोन पर न बजे। नीचे दी गई चीज़ें ठीक करें।';

  @override
  String get callSetupNotAndroid => 'इस फ़ोन पर कुछ सेट नहीं करना है।';

  @override
  String get callSetupNotifications => 'नोटिफ़िकेशन';

  @override
  String get callSetupNotificationsHelp =>
      'TalkAcharya के नोटिफ़िकेशन चालू करें।';

  @override
  String get callSetupCallChannel => 'कॉल की घंटी';

  @override
  String get callSetupCallChannelHelp =>
      '\"Incoming consultations\" वाला विकल्प आवाज़ के साथ चालू रहना चाहिए।';

  @override
  String get callSetupFullScreen => 'लॉक स्क्रीन पर कॉल दिखाना';

  @override
  String get callSetupFullScreenHelp =>
      'फ़ोन कॉल की तरह कॉल पूरी स्क्रीन पर आए और फ़ोन जगाए।';

  @override
  String get callSetupBattery => 'बैटरी ऑप्टिमाइज़ेशन';

  @override
  String get callSetupBatteryHelp =>
      'TalkAcharya को \"Don\'t optimise\" / \"Unrestricted\" पर रखें ताकि कॉल ऐप को जगा सके।';

  @override
  String get callSetupAutostart => 'ऑटोस्टार्ट (फ़ोन कंपनी की सेटिंग)';

  @override
  String get callSetupAutostartHelp =>
      'आपके फ़ोन में ऐप को जागने से रोकने वाला अलग स्विच है। TalkAcharya के लिए उसे चालू करें।';

  @override
  String get callSetupLockScreen => 'लॉक स्क्रीन पर दिखाएँ (Xiaomi)';

  @override
  String get callSetupLockScreenHelp =>
      'Other permissions में \"Show on lock screen\" और \"Display pop-up windows\" की अनुमति दें।';

  @override
  String get callSetupFix => 'ठीक करें';

  @override
  String get callSetupCheck => 'देखें';

  @override
  String get callSetupTestTitle => 'जाँच करें';

  @override
  String get callSetupTestBody =>
      'बटन दबाएँ, फ़ोन लॉक करें और रुकें — लगभग 10 सेकंड में कॉल की तरह घंटी बजनी चाहिए।';

  @override
  String get callSetupTestButton => 'मुझे टेस्ट कॉल भेजें';

  @override
  String callSetupTestSent(int seconds) {
    return 'टेस्ट कॉल $seconds सेकंड में आएगी — अभी फ़ोन लॉक करें।';
  }

  @override
  String get callSetupTestNoPhone =>
      'यह फ़ोन अभी कॉल के लिए रजिस्टर नहीं है। इंटरनेट चालू रखकर ऐप एक बार खोलें, फिर कोशिश करें।';

  @override
  String get callSetupTestWorked =>
      'टेस्ट कॉल आप तक पहुँची। इस फ़ोन पर कॉल बजेगी।';

  @override
  String get callSetupHomeTitle => 'फ़ोन लॉक होने पर कॉल शायद न बजे';

  @override
  String get callSetupHomeBody => 'फ़ोन की एक सेटिंग ठीक करने के लिए दबाएँ।';

  @override
  String get authSessionReplaced =>
      'आपका अकाउंट किसी दूसरे फ़ोन पर लॉग इन हुआ, इसलिए इस फ़ोन से लॉग आउट कर दिया गया।';

  @override
  String get appUpdateAvailable => 'ऐप का नया वर्ज़न उपलब्ध है।';

  @override
  String get appUpdateAction => 'अपडेट करें';

  @override
  String get appUpdateReady =>
      'अपडेट डाउनलोड हो गया। पूरा करने के लिए ऐप दोबारा खोलें।';

  @override
  String get appUpdateRestart => 'दोबारा खोलें';

  @override
  String get nextOnlineSet => 'अगला ऑनलाइन समय चुनें';

  @override
  String nextOnlineBack(String when) {
    return '$when वापस · बदलें';
  }

  @override
  String nextOnlineSheetTitle(String channel) {
    return '$channel फिर कब से लेंगे?';
  }

  @override
  String nextOnlineInfo(String channel) {
    return '$channel तब तक बंद रहेगा और समय होते ही अपने आप चालू हो जाएगा। ग्राहकों को दिखेगा कि आप कब लौटेंगे।';
  }

  @override
  String get nextOnlineDay => 'दिन';

  @override
  String get nextOnlineTime => 'समय';

  @override
  String get nextOnlineToday => 'आज';

  @override
  String get nextOnlineTomorrow => 'कल';

  @override
  String nextOnlineWhen(String day, String time) {
    return '$day, $time';
  }

  @override
  String get nextOnlinePickDate => 'तारीख़ चुनें';

  @override
  String get nextOnlineCustomTime => 'कोई और समय';

  @override
  String get nextOnlineConfirm => 'अगला ऑनलाइन समय तय करें';

  @override
  String nextOnlineConfirmAt(String when) {
    return '$when वापस';
  }

  @override
  String nextOnlineTurnOn(String channel) {
    return '$channel अभी चालू करें';
  }

  @override
  String get nextOnlinePast => 'आगे का कोई समय चुनें';

  @override
  String nextOnlineDone(String channel, String when) {
    return '$channel $when तक बंद है';
  }

  @override
  String nextOnlineCleared(String channel) {
    return '$channel फिर से चालू है';
  }

  @override
  String incomingCallKind(String channel) {
    return '$channel का अनुरोध आया है';
  }

  @override
  String get incomingCallCustomer => 'ग्राहक';

  @override
  String get incomingCallHint => 'एक ग्राहक आपका इंतज़ार कर रहा है';

  @override
  String get incomingCallTest => 'टेस्ट कॉल';

  @override
  String get incomingCallTestHint => 'परामर्श आने पर आपका फ़ोन इसी तरह बजेगा';

  @override
  String get incomingCallAccept => 'स्वीकार करें';

  @override
  String get incomingCallDecline => 'अस्वीकार करें';

  @override
  String get pubTitle => 'सार्वजनिक प्रोफ़ाइल';

  @override
  String get pubMenuSub => 'देखें कि ग्राहकों को आपकी प्रोफ़ाइल कैसी दिखती है';

  @override
  String get pubNote => 'ग्राहकों को आपकी प्रोफ़ाइल ऐसी दिखती है।';

  @override
  String get pubHidden => 'आपकी प्रोफ़ाइल अभी ग्राहकों से छिपी हुई है।';

  @override
  String get pubEdit => 'बदलें';

  @override
  String get pubOnline => 'अभी ऑनलाइन';

  @override
  String get pubOffline => 'ऑफ़लाइन';

  @override
  String get pubPhotos => 'तस्वीरें';

  @override
  String pubPhotosWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count और तस्वीरें समीक्षा में हैं',
      one: '1 और तस्वीर समीक्षा में है',
    );
    return '$_temp0';
  }

  @override
  String pubPhotosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count तस्वीरें',
      one: '1 तस्वीर',
    );
    return '$_temp0';
  }

  @override
  String pubPhotoOf(int index, int total) {
    return '$total में से $index';
  }

  @override
  String get pubPhotosEmpty =>
      'आपकी प्रोफ़ाइल पर अभी कोई तस्वीर नहीं है। ग्राहक उसी प्रोफ़ाइल पर भरोसा करते हैं जिसे वे देख सकें।';

  @override
  String get pubAddPhotos => 'तस्वीरें जोड़ें';

  @override
  String get pubManage => 'तस्वीरें संभालें';

  @override
  String get pubSeeAll => 'सभी देखें';

  @override
  String pubPerMinute(String price) {
    return '$price/मिनट';
  }

  @override
  String get pubRatesEmpty => 'अभी कोई दर तय नहीं है।';

  @override
  String get pubExpertise => 'विशेषज्ञता';

  @override
  String get pubLanguages => 'भाषाएँ';

  @override
  String get pubNothingYet => 'अभी कुछ नहीं जोड़ा गया।';

  @override
  String get pubAbout => 'परिचय';

  @override
  String get pubAboutEmpty =>
      'अपने बारे में कुछ पंक्तियाँ लिखें, ताकि ग्राहक जान सकें कि वे किससे बात कर रहे हैं।';

  @override
  String get pubReadMore => 'और पढ़ें';

  @override
  String get pubReadLess => 'कम दिखाएँ';

  @override
  String get pubReviews => 'ग्राहक क्या कहते हैं';

  @override
  String get pubReviewsEmpty =>
      'आपकी अच्छी रेटिंग वाली, लिखी हुई समीक्षाएँ यहाँ दिखेंगी।';

  @override
  String get kycAadhaar => 'आधार कार्ड';

  @override
  String get kycBankProof => 'बैंक प्रमाण';

  @override
  String get kycOtherDocument => 'एक ज़रूरी दस्तावेज़';

  @override
  String get kycAadhaarInvalid => 'आधार में 12 अंक होते हैं';

  @override
  String get kycNumberNeeded => 'पहले दस्तावेज़ का नंबर डालें';

  @override
  String get kycDocVerified => 'सत्यापित';

  @override
  String get kycDocSentBack => 'वापस भेजा गया: कृपया दोबारा अपलोड करें';

  @override
  String get kycDocNeeded => 'ज़रूरी';

  @override
  String get kycDocOptional => 'वैकल्पिक';

  @override
  String get kycDocWaiting => 'समीक्षा का इंतज़ार';

  @override
  String kycDocEndsIn(String digits) {
    return 'आख़िरी अंक $digits';
  }

  @override
  String get kycDocReplace => 'बदलें';

  @override
  String kycDocNumber(String document) {
    return '$document नंबर';
  }

  @override
  String kycDocNumberKeep(String digits) {
    return '$digits पर ख़त्म होने वाला नंबर रखना हो तो ख़ाली छोड़ें';
  }

  @override
  String get kycDocAddPhoto => 'इसकी तस्वीर जोड़ें';

  @override
  String get kycDocReplacePhoto => 'नई तस्वीर अपलोड करें';

  @override
  String get wizDocsRequired => 'ज़रूरी बताए गए सभी दस्तावेज़ जोड़ें';

  @override
  String get obStageDocuments => 'दस्तावेज़ों की जाँच';

  @override
  String get obStageInterview => 'इंटरव्यू';

  @override
  String get obStageDecision => 'अंतिम निर्णय';

  @override
  String get obFixTitle => 'कुछ चीज़ों पर आपका ध्यान चाहिए';

  @override
  String get obFixBody =>
      'हमारे समीक्षक ने नीचे दी गई चीज़ें वापस भेजी हैं। इन्हें ठीक करें, आपका आवेदन आगे बढ़ जाएगा।';

  @override
  String get obBankFixTitle => 'आपके बैंक विवरण में सुधार चाहिए';

  @override
  String get obBankFix => 'बैंक विवरण ठीक करें';

  @override
  String get obInterviewTitle => 'आपका इंटरव्यू';

  @override
  String obInterviewWhen(String when) {
    return '$when';
  }

  @override
  String get obInterviewPhone => 'हम आपके रजिस्टर्ड नंबर पर कॉल करेंगे।';

  @override
  String get obInterviewWhatsapp =>
      'हम आपके रजिस्टर्ड नंबर पर व्हाट्सऐप कॉल करेंगे।';

  @override
  String get obInterviewLink => 'उस समय नीचे दिए मीटिंग लिंक से जुड़ें।';

  @override
  String get obInterviewJoin => 'मीटिंग लिंक खोलें';

  @override
  String get obInterviewWaiting =>
      'आपके दस्तावेज़ ठीक हैं। हम इंटरव्यू का समय तय करके आपको बताएँगे।';

  @override
  String get obInterviewMissed =>
      'आप इंटरव्यू में नहीं आ सके। हम नया समय तय करके आपको बताएँगे।';

  @override
  String obInterviewToday(String time) {
    return 'आज, $time';
  }

  @override
  String obInterviewTomorrow(String time) {
    return 'कल, $time';
  }

  @override
  String obInterviewOn(String date, String time) {
    return '$date, $time';
  }

  @override
  String get reportsTitle => 'सत्र की शिकायतें';

  @override
  String get reportsMenuSub => 'ग्राहकों ने क्या शिकायत की, और आपका पक्ष';

  @override
  String get reportsSubtitle =>
      'जब कोई ग्राहक किसी सत्र की शिकायत करता है, तो वह यहाँ दिखती है और हमारी टीम के निर्णय से पहले आप अपना पक्ष रख सकते हैं।';

  @override
  String get reportsDetailTitle => 'शिकायत';

  @override
  String get reportsEmptyTitle => 'कोई शिकायत नहीं';

  @override
  String get reportsEmptyBody =>
      'किसी ग्राहक ने आपके किसी सत्र की शिकायत नहीं की है।';

  @override
  String get reportsACustomer => 'एक ग्राहक';

  @override
  String get reportsReplyNeeded => 'आपका जवाब चाहिए';

  @override
  String get reportsUnderReview => 'जाँच चल रही है';

  @override
  String get reportsCleared => 'कोई कार्रवाई नहीं';

  @override
  String get reportsDecided => 'निर्णय हो गया';

  @override
  String reportsWaitingTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count शिकायतों पर आपका जवाब चाहिए',
      one: '1 शिकायत पर आपका जवाब चाहिए',
    );
    return '$_temp0';
  }

  @override
  String get reportsWaitingBody =>
      'हमारी टीम आपका पक्ष सुनने के बाद, या समय पूरा होने पर निर्णय लेती है।';

  @override
  String reportsReplyBy(String when) {
    return '$when तक जवाब दें';
  }

  @override
  String get reportsTypeBilling => 'शुल्क के बारे में';

  @override
  String get reportsTypeConduct => 'व्यवहार के बारे में';

  @override
  String get reportsTypeQuality => 'सत्र की गुणवत्ता के बारे में';

  @override
  String get reportsTypeNoShow => 'सत्र नहीं मिला';

  @override
  String get reportsTypeTechnical => 'तकनीकी समस्या';

  @override
  String get reportsTypeOther => 'एक शिकायत';

  @override
  String get reportsHeroReplyBody =>
      'बताएँ कि इस सत्र में क्या हुआ। हमारी टीम निर्णय से पहले दोनों पक्ष पढ़ती है।';

  @override
  String reportsHeroReplyBy(String when) {
    return '$when तक बताएँ कि इस सत्र में क्या हुआ। हमारी टीम निर्णय से पहले दोनों पक्ष पढ़ती है।';
  }

  @override
  String get reportsHeroReviewBody =>
      'हमारी टीम इसे देख रही है। निर्णय होते ही आपको बताया जाएगा।';

  @override
  String get reportsHeroClearedBody =>
      'हमारी टीम ने जाँच की और आपके ख़िलाफ़ कोई कार्रवाई नहीं की।';

  @override
  String get reportsHeroDecidedBody =>
      'हमारी टीम ने इस शिकायत पर निर्णय ले लिया है। परिणाम नीचे है।';

  @override
  String reportsSaidTitle(String name) {
    return '$name ने क्या कहा';
  }

  @override
  String get reportsFactSession => 'सत्र';

  @override
  String get reportsFactLength => 'अवधि';

  @override
  String get reportsFactBilled => 'बिल';

  @override
  String reportsMinutes(int count) {
    return '$count मिनट';
  }

  @override
  String get reportsMySideTitle => 'आपका पक्ष';

  @override
  String get reportsMySideHint => 'अपने शब्दों में बताएँ कि क्या हुआ।';

  @override
  String get reportsReplyHint =>
      'जैसे: सत्र कितनी देर चला, आपने क्या बताया, क्या गड़बड़ हुई और क्यों।';

  @override
  String get reportsReplyNote =>
      'यह हमारी समीक्षा टीम को जाता है, ग्राहक को नहीं। आप एक ही बार जवाब दे सकते हैं, इसलिए जो भी कहना हो सब लिखें।';

  @override
  String get reportsReplySend => 'मेरा जवाब भेजें';

  @override
  String get reportsReplyTooShort =>
      'जो हुआ उसके बारे में कम से कम एक वाक्य लिखें';

  @override
  String get reportsReplySent => 'आपका जवाब हमारी टीम को भेज दिया गया है';

  @override
  String reportsSentAt(String when) {
    return '$when को भेजा गया';
  }

  @override
  String get reportsNoReply => 'निर्णय होने से पहले कोई जवाब नहीं दिया गया।';

  @override
  String get reportsOutcomeTitle => 'क्या निर्णय हुआ';

  @override
  String get reportsOutcomeNone => 'आपके ख़िलाफ़ कोई कार्रवाई नहीं हुई।';

  @override
  String get reportsOutcomeRefund =>
      'ग्राहक को रिफ़ंड दिया गया। इस सत्र की आपकी कमाई वैसी ही है।';

  @override
  String reportsOutcomePenalty(String amount) {
    return 'ग्राहक को रिफ़ंड दिया गया, और आपकी कमाई से $amount काटे गए।';
  }

  @override
  String get reportsOutcomeNote => 'हमारी टीम की टिप्पणी';

  @override
  String get delAccTitle => 'खाता हटाएँ';

  @override
  String get delAccHeroTitle => 'अपना खाता हटाएँ';

  @override
  String get delAccStepNow => 'आप तुरंत हर फ़ोन से साइन आउट हो जाएँगे।';

  @override
  String delAccStepWait(int days) {
    return '$days दिन बाद आपका खाता मिटा दिया जाएगा।';
  }

  @override
  String delAccStepCancel(int days) {
    return 'मन बदल गया? $days दिन के भीतर दोबारा साइन इन करें, खाता हटाना रद्द हो जाएगा।';
  }

  @override
  String get delAccRemovedTitle => 'क्या हटाया जाएगा';

  @override
  String get delAccRemoved1 =>
      'आपका नाम, फ़ोन नंबर, फ़ोटो और प्रोफ़ाइल की बाक़ी जानकारी';

  @override
  String get delAccRemoved3 => 'आपके डिवाइस और सूचनाएँ';

  @override
  String get delAccKeptTitle => 'हम क्या रखते हैं';

  @override
  String get delAccKept1 =>
      'भुगतान, वॉलेट और इनवॉइस के रिकॉर्ड, जितने समय तक क़ानून कहता है — आपके नाम के बिना';

  @override
  String get delAccKept2 =>
      'पुराने परामर्श, चैट और समीक्षाएँ: दूसरे व्यक्ति के पास उनकी प्रति रहती है, आपकी ओर से \"हटाया गया उपयोगकर्ता\" दिखता है';

  @override
  String get delAccInSession =>
      'आपका एक परामर्श चल रहा है। पहले उसे पूरा या रद्द करें।';

  @override
  String get delAccReasonTitle => 'आप क्यों जा रहे हैं?';

  @override
  String get delAccReasonHint =>
      'वैकल्पिक। इससे हमें बेहतर करने में मदद मिलती है।';

  @override
  String delAccUnderstand(int days) {
    return 'मैं समझता/समझती हूँ कि $days दिन बाद इसे वापस नहीं लिया जा सकता';
  }

  @override
  String get delAccButton => 'मेरा खाता हटाएँ';

  @override
  String get delAccSheetTitle => 'अपना खाता हटाएँ?';

  @override
  String get delAccSheetBody => 'आप अभी हर फ़ोन से साइन आउट हो जाएँगे।';

  @override
  String get delAccKeep => 'खाता रखें';

  @override
  String get delAccDone => 'आपका खाता हटाने के लिए निर्धारित हो गया है';

  @override
  String get delAccMenu => 'खाता हटाएँ';

  @override
  String get delAccMenuSub => 'अपना खाता और डेटा मिटाएँ';

  @override
  String get delAccRemovedAstro =>
      'आपकी प्रोफ़ाइल का विवरण और तस्वीरें, पहचान के दस्तावेज़ और बैंक विवरण';

  @override
  String get delAccPayoutNote =>
      'हटाने से पहले किसी भी लंबित भुगतान का इंतज़ार करें। बैंक विवरण मिटने के बाद हम उसे नहीं भेज पाएँगे।';

  @override
  String get primerAllow => 'सभी की अनुमति दें';

  @override
  String get primerLater => 'अभी नहीं';

  @override
  String get primerDone => 'आगे बढ़ें';

  @override
  String get primerOpenSettings => 'सेटिंग खोलें';

  @override
  String get primerAllowed => 'अनुमति मिल गई';

  @override
  String get primerNotifications => 'सूचनाएँ';

  @override
  String get primerMicrophone => 'माइक्रोफ़ोन';

  @override
  String get primerCamera => 'कैमरा';

  @override
  String get primerTitle => 'अपनी पहली कॉल के लिए तैयार रहें';

  @override
  String get primerBody =>
      'इन्हें अभी एक बार अनुमति दे दें, ताकि ग्राहक की कॉल किसी अनुमति के सवाल पर न अटके।';

  @override
  String get primerNotificationsWhy =>
      'ताकि परामर्श का अनुरोध आने पर आपका फ़ोन बजे, लॉक होने पर भी';

  @override
  String get primerMicrophoneWhy => 'वॉइस और वीडियो परामर्श के लिए';

  @override
  String get primerCameraWhy => 'वीडियो परामर्श और लाइव जाने के लिए';

  @override
  String get primerBlockedNote =>
      'कुछ की अनुमति नहीं मिली। आप इसे फ़ोन की सेटिंग में चालू कर सकते हैं; इसके बिना उस तरह की कॉल नहीं चलेंगी।';

  @override
  String get authJoinTitle => 'नए हैं? ज्योतिषी के रूप में जुड़ें';

  @override
  String get authJoinBody =>
      'अलग से साइन-अप नहीं है। ऊपर अपना मोबाइल नंबर डालें, आपका आवेदन वहीं से शुरू हो जाएगा।';

  @override
  String get authJoinStep1 => 'अपना मोबाइल नंबर सत्यापित करें';

  @override
  String get authJoinStep2 => 'अपनी प्रोफ़ाइल भरें: विशेषज्ञता, भाषाएँ, अनुभव';

  @override
  String get authJoinStep3 => 'अपने दस्तावेज़ और बैंक विवरण अपलोड करें';

  @override
  String get authJoinStep4 =>
      'हमारी टीम के साथ एक छोटा इंटरव्यू, फिर आप स्वीकृत';

  @override
  String get trainSubtitle =>
      'TalkAcharya पर काम करने के छोटे पाठ। ये यहीं ऐप में चलते हैं।';

  @override
  String get trainRequiredShelf => 'ज़रूरी';

  @override
  String get trainMoreShelf => 'और पाठ';

  @override
  String get trainHeroDone => 'ट्रेनिंग पूरी हुई';

  @override
  String trainHeroCount(int done, int total) {
    return '$total में से $done ज़रूरी पाठ पूरे';
  }

  @override
  String get trainHeroDoneBody =>
      'आपने सभी ज़रूरी पाठ पूरे कर लिए हैं। जब चाहें इन्हें दोबारा देख सकते हैं।';

  @override
  String get trainHeroBlockedBody =>
      'ऐप इस्तेमाल करने के लिए ज़रूरी पाठ पूरे करें।';

  @override
  String get trainHeroRequiredBody => 'ये पाठ हर ज्योतिषी के लिए ज़रूरी हैं।';

  @override
  String get trainHeroOptionalBody =>
      'पहला परामर्श लेने से पहले इन्हें देख लेना अच्छा रहेगा।';

  @override
  String get trainLanguage => 'पाठ की भाषा';

  @override
  String get trainDone => 'पूरा';

  @override
  String get trainQuizLeft => 'क्विज़ बाकी';

  @override
  String trainPercent(int percent) {
    return '$percent% देखा';
  }

  @override
  String get trainRequiredTag => 'ज़रूरी';

  @override
  String get trainEnterApp => 'ऐप में जाएँ';

  @override
  String get trainNoVideo => 'इस पाठ का वीडियो अभी नहीं है।';

  @override
  String get trainCantPlay =>
      'वीडियो नहीं चल पाया। इंटरनेट जाँचें और दोबारा कोशिश करें।';

  @override
  String get trainLessonDone => 'पाठ पूरा हुआ';

  @override
  String get trainAbout => 'इस पाठ के बारे में';

  @override
  String get trainStateDone => 'पाठ पूरा हुआ';

  @override
  String get trainStateDoneBody =>
      'आप इसे कभी भी दोबारा देख सकते हैं और किसी भी हिस्से पर जा सकते हैं।';

  @override
  String get trainStateQuiz => 'अब क्विज़';

  @override
  String get trainStateQuizBody =>
      'आपने पाठ देख लिया है। इसे पूरा करने के लिए कुछ सवालों के जवाब दें।';

  @override
  String trainStateWatching(int percent) {
    return '$percent% देखा';
  }

  @override
  String trainStateWatchingBody(int needed) {
    return 'पाठ का $needed% देखने पर ही यह गिना जाएगा। आप पीछे जा सकते हैं, पर आगे नहीं बढ़ा सकते।';
  }

  @override
  String get trainTakeQuiz => 'क्विज़ दें';

  @override
  String get trainQuizTitle => 'क्विज़';

  @override
  String get trainQuizSubmit => 'जवाब भेजें';

  @override
  String trainQuizQuestion(int number) {
    return 'सवाल $number';
  }

  @override
  String get trainQuizPassed => 'पास';

  @override
  String trainQuizPassedBody(int score) {
    return 'आपके $score% अंक आए। यह पाठ पूरा हुआ।';
  }

  @override
  String get trainQuizFailed => 'थोड़ा और';

  @override
  String trainQuizFailedBody(int score, int pass) {
    return 'आपके $score% अंक आए। पास होने के लिए $pass% चाहिए। एक बार और कोशिश करें।';
  }

  @override
  String get trainQuizContinue => 'आगे बढ़ें';

  @override
  String get trainQuizRetry => 'दोबारा कोशिश करें';

  @override
  String get trainGateTitle => 'अपनी ट्रेनिंग पूरी करें';

  @override
  String get trainGateBody =>
      'आपका खाता मंज़ूर हो गया है। परामर्श शुरू करने से पहले ज़रूरी पाठ देख लें। इसमें ज़्यादा समय नहीं लगता।';

  @override
  String get trainGateStart => 'ट्रेनिंग शुरू करें';

  @override
  String get trainGateContinue => 'ट्रेनिंग जारी रखें';

  @override
  String get trainWhileWaiting => 'तब तक ट्रेनिंग देख लें';

  @override
  String get trainWhileWaitingBody =>
      'अभी पूरे किए पाठ मंज़ूरी के बाद गिने जाएँगे।';

  @override
  String get ratesSetByPlatformTitle => 'आपकी दरें TalkAcharya तय करता है';

  @override
  String get ratesSetByPlatformBody =>
      'हम इन्हें आपके प्रदर्शन से तय करते हैं — रेटिंग, दोबारा आने वाले ग्राहक, आप कितनी जल्दी जवाब देते हैं। अच्छा कर रहे हैं और ज़्यादा दर चाहते हैं? बदलाव का अनुरोध करें, हमारी टीम देखेगी।';

  @override
  String get ratesRequestChange => 'दर बदलने का अनुरोध करें';

  @override
  String get ratesNotSetYet => 'अभी तय नहीं — हमारी टीम तय करेगी';

  @override
  String get wsFeedbackRates => 'दर में बदलाव';

  @override
  String get wsFeedbackRatesHint =>
      'कौन-सी दर बदलवाना चाहते हैं, और क्यों? जैसे आपकी रेटिंग, दोबारा आने वाले ग्राहक, अनुभव।';

  @override
  String get assistantTitle => 'असिस्टेंट चैट';

  @override
  String get assistantInboxSubtitle =>
      'ग्राहक आपकी प्रोफ़ाइल से मुफ़्त संदेश भेजते हैं';

  @override
  String assistantWaitingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ग्राहक आपके जवाब का इंतज़ार कर रहे हैं',
      one: '1 ग्राहक आपके जवाब का इंतज़ार कर रहा है',
    );
    return '$_temp0';
  }

  @override
  String get assistantInboxEmptyTitle => 'अभी कोई संदेश नहीं';

  @override
  String get assistantInboxEmptyBody =>
      'जब कोई ग्राहक आपकी प्रोफ़ाइल से संदेश भेजेगा, वह यहाँ दिखेगा।';

  @override
  String get assistantYouPrefix => 'आप: ';

  @override
  String get assistantRoomSubtitleAstro =>
      'असिस्टेंट चैट · ग्राहक के लिए मुफ़्त';

  @override
  String get assistantHintAstro => 'जवाब लिखें';

  @override
  String get assistantEmptyTitleAstro => 'अभी यहाँ कुछ नहीं';

  @override
  String get assistantEmptyBodyAstro => 'इस ग्राहक के संदेश यहाँ दिखेंगे।';

  @override
  String get assistantIntroAstro =>
      'ग्राहक ने आपकी प्रोफ़ाइल से यह मुफ़्त चैट शुरू की है। यह पेड परामर्श नहीं है — पूरी रीडिंग के लिए उनसे परामर्श शुरू करने को कहें।';

  @override
  String get assistantWaitForReply =>
      'और संदेश भेजने से पहले जवाब का इंतज़ार है।';

  @override
  String get assistantBlocked => 'इस चैट में संदेश बंद हैं।';

  @override
  String get assistantDisabled => 'असिस्टेंट चैट अभी उपलब्ध नहीं है।';

  @override
  String get assistantNotSent => 'नहीं भेजा गया · विकल्पों के लिए टैप करें';

  @override
  String get assistantRetry => 'फिर से कोशिश करें';

  @override
  String get assistantDiscard => 'संदेश हटाएँ';

  @override
  String get assistantToday => 'आज';

  @override
  String get assistantYesterday => 'कल';

  @override
  String get msTitle => 'मेरा स्टोर';

  @override
  String get msSubtitle => 'आपके प्रोडक्ट, सेवाएँ और ऑर्डर';

  @override
  String get msSubtitleNew => 'अपने प्रोडक्ट और सेवाएँ बेचें';

  @override
  String get msEditStore => 'स्टोर की जानकारी';

  @override
  String get msTabListings => 'लिस्टिंग';

  @override
  String get msTabOrders => 'ऑर्डर';

  @override
  String get msTabBookings => 'बुकिंग';

  @override
  String get msAddListing => 'जोड़ें';

  @override
  String get msUnavailableTitle => 'बिक्री अभी शुरू नहीं हुई';

  @override
  String get msUnavailableBody =>
      'जल्द ही आप यहाँ अपने प्रोडक्ट और सेवाएँ बेच सकेंगे।';

  @override
  String get msIntroTitle => 'TalkAcharya पर आपका अपना स्टोर';

  @override
  String get msIntroBody =>
      'जिस पर आपको भरोसा है वह बेचें — अभिमंत्रित रुद्राक्ष, यंत्र, रत्न — और वे पूजाएँ व अनुष्ठान जो आप करते हैं। ग्राहक इन्हें स्टोर और आपकी प्रोफ़ाइल पर पाएँगे।';

  @override
  String get msStep1Title => 'अपना स्टोर बनाएँ';

  @override
  String get msStep1Body =>
      'एक नाम और वह पता जहाँ से पार्सल उठाए जाएँगे। हमारी टीम इसे स्वीकृत करती है।';

  @override
  String get msStep2Title => 'प्रोडक्ट और सेवाएँ जोड़ें';

  @override
  String get msStep2Body =>
      'फ़ोन से फ़ोटो, विवरण, कीमत और स्टॉक। फ़ोटो अपने-आप सही आकार में कट जाती हैं।';

  @override
  String get msStep3Title => 'छोटी जाँच, फिर लाइव';

  @override
  String get msStep3Body =>
      'लाइव होने से पहले हम हर लिस्टिंग में नतीजों के वादे जाँचते हैं।';

  @override
  String get msStep4Title => 'कमाई के साथ भुगतान';

  @override
  String get msStep4Body =>
      'ऑर्डर भेजें या बुक की गई सेवा करें; आपका हिस्सा आपके पेआउट में जुड़ता है।';

  @override
  String get msSetUpStore => 'मेरा स्टोर बनाएँ';

  @override
  String get msPendingTitle => 'स्वीकृति का इंतज़ार';

  @override
  String get msPendingBody =>
      'हमारी टीम आपका स्टोर देख रही है। तब तक आप लिस्टिंग तैयार कर सकते हैं — दोनों स्वीकृत होने पर लाइव होंगी।';

  @override
  String get msSuspendedTitle => 'आपका स्टोर रुका हुआ है';

  @override
  String get msSuspendedBody =>
      'आपकी लिस्टिंग ग्राहकों को नहीं दिख रही। जानकारी के लिए सहायता को लिखें।';

  @override
  String get msNoListingsTitle => 'अभी कुछ नहीं जोड़ा';

  @override
  String get msNoListingsBody =>
      'पहला प्रोडक्ट या सेवा जोड़ने के लिए ‘जोड़ें’ पर टैप करें।';

  @override
  String get msOrdersAfterApproval =>
      'स्टोर स्वीकृत होने के बाद ऑर्डर और बुकिंग यहाँ दिखेंगी।';

  @override
  String get msNoOrdersTitle => 'अभी कोई ऑर्डर नहीं';

  @override
  String get msNoOrdersBody =>
      'जब कोई ग्राहक आपका सामान खरीदेगा, वह यहाँ दिखेगा।';

  @override
  String get msNoBookingsTitle => 'अभी कोई बुकिंग नहीं';

  @override
  String get msNoBookingsBody =>
      'ग्राहक आपसे जो सेवाएँ बुक करेंगे, वे यहाँ दिखेंगी।';

  @override
  String get msOrdersToDo => 'करना है';

  @override
  String get msOrdersEarlier => 'पहले के';

  @override
  String get msStatusDraft => 'ड्राफ़्ट';

  @override
  String get msStatusInReview => 'जाँच में';

  @override
  String get msStatusLive => 'लाइव';

  @override
  String get msStatusChanges => 'बदलाव ज़रूरी';

  @override
  String get msOutOfStock => 'स्टॉक ख़त्म';

  @override
  String msStockCount(int count) {
    return '$count स्टॉक में';
  }

  @override
  String msSoldCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बिके',
      one: '1 बिका',
      zero: 'अभी बिका नहीं',
    );
    return '$_temp0';
  }

  @override
  String get msTeamSaid => 'हमारी टीम ने कहा';

  @override
  String get msOrderAwaiting => 'आपकी मंज़ूरी चाहिए';

  @override
  String get msOrderNew => 'नया';

  @override
  String get msOrderPreparing => 'तैयार हो रहा';

  @override
  String get msOrderShipped => 'भेजा गया';

  @override
  String get msOrderDelivered => 'पहुँच गया';

  @override
  String get msOrderCompleted => 'पूरा';

  @override
  String get msOrderCancelled => 'रद्द';

  @override
  String get msOrderReturned => 'लौटाया गया';

  @override
  String get msBookingToDo => 'करना है';

  @override
  String get msBookingPerformed => 'हो गई';

  @override
  String get msBookingProofShared => 'प्रमाण भेजा';

  @override
  String get msBookingDone => 'पूरी';

  @override
  String get msBookingCancelled => 'रद्द';

  @override
  String msBookingFor(String date) {
    return '$date के लिए';
  }

  @override
  String get msMarkPerformed => 'हो गई चिह्नित करें';

  @override
  String get msShareProof => 'फ़ोटो / वीडियो भेजें';

  @override
  String get msProofPhoto => 'एक फ़ोटो';

  @override
  String get msProofVideo => 'एक वीडियो';

  @override
  String get msProofShared => 'ग्राहक को भेज दिया';

  @override
  String get msSetupSubtitle =>
      'ग्राहक नाम देखते हैं; पता सिर्फ़ पिकअप के लिए है।';

  @override
  String get msStoreSection => 'आपका स्टोर';

  @override
  String get msStoreName => 'स्टोर का नाम';

  @override
  String get msStoreAbout => 'स्टोर के बारे में';

  @override
  String get msStoreAboutHint => 'आप क्या बेचते हैं और ग्राहक भरोसा क्यों करें';

  @override
  String get msPickupSection => 'पिकअप का पता';

  @override
  String get msPickupHint =>
      'जहाँ से कूरियर पार्सल लेगा। ग्राहकों को नहीं दिखता।';

  @override
  String get msAddressLine1 => 'मकान / दुकान, गली';

  @override
  String get msAddressLine2 => 'इलाका, लैंडमार्क (वैकल्पिक)';

  @override
  String get msCity => 'शहर';

  @override
  String get msState => 'राज्य';

  @override
  String get msPin => 'पिन कोड';

  @override
  String get msPinInvalid => '6 अंकों का पिन कोड डालें';

  @override
  String get msPickupPhone => 'कूरियर के लिए फ़ोन';

  @override
  String get msSetupNote =>
      'TalkAcharya ग्राहकों को बिल देता है और GST संभालता है, इसलिए आपको GSTIN की ज़रूरत नहीं। आपका हिस्सा आपकी कमाई के साथ मिलता है।';

  @override
  String get msSendForApproval => 'स्वीकृति के लिए भेजें';

  @override
  String get msStoreOpened => 'आपका स्टोर खुल गया';

  @override
  String get msStoreSentForApproval =>
      'भेज दिया — स्वीकृत होते ही आपको बताएँगे';

  @override
  String get msRequired => 'ज़रूरी';

  @override
  String get msNewListing => 'नई लिस्टिंग';

  @override
  String get msEditListing => 'लिस्टिंग बदलें';

  @override
  String get msStopSelling => 'बिक्री रोकें';

  @override
  String get msStoppedSelling => 'बिक्री से हटा दिया — फिर से ड्राफ़्ट है';

  @override
  String get msDelete => 'हटाएँ';

  @override
  String get msDeleteTitle => 'यह लिस्टिंग हटाएँ?';

  @override
  String get msDeleteBody =>
      'यह आपके स्टोर से हट जाएगी। पहले के ऑर्डर पर असर नहीं होगा।';

  @override
  String get msSaveDraft => 'ड्राफ़्ट सेव करें';

  @override
  String get msSaveChanges => 'बदलाव सेव करें';

  @override
  String get msSendForReview => 'जाँच के लिए भेजें';

  @override
  String get msSentForReview => 'जाँच के लिए भेजा — लाइव होते ही बताएँगे';

  @override
  String get msFixChecklist =>
      'सेव हो गया। जाँच के लिए भेजने से पहले ऊपर की सूची पूरी करें।';

  @override
  String get msBackToReview =>
      'सेव हो गया। टीम के बदलाव देखने तक यह बिक्री से हटा है।';

  @override
  String get msLiveEditTitle => 'यह फिर से जाँच में जाएगा';

  @override
  String get msLiveEditBody =>
      'आपने वह बदला है जो ग्राहक पढ़ते या देखते हैं। टीम की दोबारा जाँच तक लिस्टिंग बिक्री से हट जाएगी। कीमत और स्टॉक बदलने पर जाँच नहीं होती।';

  @override
  String get msLiveEditGo => 'सेव करें और भेजें';

  @override
  String get msPhotos => 'फ़ोटो';

  @override
  String msPhotosHint(int count) {
    return '$count तक। कोई भी आकार — अपने-आप कट जाती हैं। पहली फ़ोटो कवर है।';
  }

  @override
  String msPhotoLimit(int count) {
    return 'एक लिस्टिंग में $count फ़ोटो तक';
  }

  @override
  String get msPhotoCamera => 'फ़ोटो खींचें';

  @override
  String get msPhotoGallery => 'गैलरी से चुनें';

  @override
  String get msAddPhoto => 'फ़ोटो जोड़ें';

  @override
  String get msCover => 'कवर';

  @override
  String get msMakeCover => 'इसे कवर बनाएँ';

  @override
  String get msRemovePhoto => 'फ़ोटो हटाएँ';

  @override
  String get msWhatSection => 'आप क्या बेच रहे हैं';

  @override
  String get msType => 'प्रकार';

  @override
  String get msKindProduct => 'प्रोडक्ट';

  @override
  String get msKindService => 'सेवा';

  @override
  String get msCategory => 'श्रेणी';

  @override
  String get msTitleField => 'नाम';

  @override
  String get msTitleHintProduct => 'जैसे पंचमुखी रुद्राक्ष, नेपाल';

  @override
  String get msTitleHintService => 'जैसे नवग्रह शांति पूजा';

  @override
  String get msSubtitleField => 'नाम के नीचे एक लाइन (वैकल्पिक)';

  @override
  String get msDescription => 'विवरण';

  @override
  String get msDescHintProduct =>
      'यह क्या है, कहाँ से आता है, कैसे तैयार या अभिमंत्रित होता है';

  @override
  String get msDescHintService =>
      'आप क्या करते हैं, कहाँ, कितना समय लगता है, ग्राहक को क्या मिलता है';

  @override
  String get msSignificance => 'पारंपरिक महत्व (वैकल्पिक)';

  @override
  String get msHowToUse => 'कैसे पहनें / उपयोग करें (वैकल्पिक)';

  @override
  String get msHowPerformed => 'कैसे की जाती है (वैकल्पिक)';

  @override
  String get msClaimsRule =>
      'नतीजों या इलाज का वादा न करें (\"पक्का धन लाभ\", \"बीमारी ठीक\")। ऐसी लिस्टिंग लौटा दी जाती है।';

  @override
  String get msDetailsSection => 'विवरण';

  @override
  String get msPriceSection => 'कीमत और स्टॉक';

  @override
  String get msPriceHint =>
      'ग्राहक यही देते हैं, टैक्स सहित। बदलाव तुरंत लागू होते हैं।';

  @override
  String get msPrice => 'कीमत';

  @override
  String get msPriceInvalid => 'कीमत डालें';

  @override
  String get msMrp => 'एम.आर.पी. (वैकल्पिक)';

  @override
  String get msMrpHint => 'कटा हुआ दिखेगा';

  @override
  String get msMrpBelowPrice => 'कीमत से कम नहीं हो सकता';

  @override
  String get msStock => 'स्टॉक में';

  @override
  String get msStockHint => '0 = स्टॉक ख़त्म';

  @override
  String get msWeight => 'पैक वज़न';

  @override
  String get msWeightHint => 'डिलीवरी शुल्क के लिए';

  @override
  String get msLeadProduct => 'इतने दिन में भेजेंगे';

  @override
  String get msLeadService => 'इतने दिन में करेंगे';

  @override
  String get msDays => 'दिन';

  @override
  String get msDraftExplain =>
      'यह सिर्फ़ आपको दिखता है। तैयार होने पर जाँच के लिए भेजें।';

  @override
  String get msReviewExplain =>
      'हमारी टीम इसे देख रही है। लाइव होने पर सूचना मिलेगी।';

  @override
  String get msLiveExplain =>
      'ग्राहक इसे अभी खरीद सकते हैं। कीमत और स्टॉक बदलाव तुरंत लागू होते हैं।';

  @override
  String get msChecklistTitle => 'भेजने से पहले';

  @override
  String get msCheckPhoto => 'कम से कम एक फ़ोटो जोड़ें';

  @override
  String get msCheckDescription => 'कुछ लाइनों में विवरण लिखें';

  @override
  String get msCheckPrice => 'कीमत तय करें';

  @override
  String get msCheckWeight => 'पैक वज़न डालें';

  @override
  String get msOrder => 'ऑर्डर';

  @override
  String msOrderNumber(String number) {
    return 'ऑर्डर $number';
  }

  @override
  String get msItems => 'सामान';

  @override
  String get msOrderTotal => 'कुल';

  @override
  String get msShipTo => 'यहाँ भेजें';

  @override
  String get msCopyAddress => 'पता कॉपी करें';

  @override
  String get msCopied => 'कॉपी हो गया';

  @override
  String get msShipment => 'शिपमेंट';

  @override
  String get msStartPreparing => 'तैयार करना शुरू करें';

  @override
  String get msMarkShipped => 'भेजा गया चिह्नित करें';

  @override
  String get msShipTitle => 'शिपिंग विवरण';

  @override
  String get msShipHint => 'ग्राहक इनसे पार्सल ट्रैक करेगा।';

  @override
  String get msCourier => 'कूरियर';

  @override
  String get msAwb => 'AWB / ट्रैकिंग नंबर';

  @override
  String get msTrackingLink => 'ट्रैकिंग लिंक (वैकल्पिक)';

  @override
  String get msCancelOrder => 'ऑर्डर रद्द करें';

  @override
  String get msCancelOrderTitle => 'यह ऑर्डर रद्द करें?';

  @override
  String get msCancelReason => 'कारण (ग्राहक देखेगा)';

  @override
  String get histTitle => 'परामर्श इतिहास';

  @override
  String get histSubtitle =>
      'हर सेशन — ग्राहक की जानकारी और आगे बात करने के तरीके।';

  @override
  String get histSearch => 'नाम, फ़ोन या सेशन ID खोजें';

  @override
  String get histFilterAll => 'सभी';

  @override
  String get histFilterFavourites => 'पसंदीदा';

  @override
  String get histEmptyTitle => 'अभी कोई सेशन नहीं';

  @override
  String get histEmptyBody => 'पूरे हुए चैट और कॉल यहाँ दिखेंगे।';

  @override
  String get histEmptyFilter => 'कुछ नहीं मिला';

  @override
  String get histLoadMore => 'और दिखाएँ';

  @override
  String get histLoading => 'लोड हो रहा है…';

  @override
  String get histPerformance => 'आपका प्रदर्शन';

  @override
  String get histNoteTitle => 'निजी नोट';

  @override
  String get histNoteHint =>
      'यह सिर्फ़ आप देख सकते हैं — जैसे: करियर का सवाल, दिवाली के बाद बात करें';

  @override
  String get histCancel => 'रद्द करें';

  @override
  String get histSave => 'सेव करें';

  @override
  String get histFirstSession => 'पहला सेशन';

  @override
  String histSessionNumber(int n) {
    return 'सेशन $n';
  }

  @override
  String get histRepeatClient => 'पुराना ग्राहक';

  @override
  String get histFavourite => 'पसंदीदा';

  @override
  String get histCustomer => 'ग्राहक';

  @override
  String get histBirthDate => 'जन्म तिथि';

  @override
  String get histBirthPlace => 'जन्म स्थान';

  @override
  String get histGender => 'लिंग';

  @override
  String get histGenderMale => 'पुरुष';

  @override
  String get histGenderFemale => 'महिला';

  @override
  String get histDuration => 'अवधि';

  @override
  String get histEarned => 'आपकी कमाई';

  @override
  String get histRating => 'रेटिंग';

  @override
  String get histStatusCompleted => 'पूरा';

  @override
  String get histStatusCancelled => 'रद्द';

  @override
  String get histStatusMissed => 'छूट गया';

  @override
  String get histStatusDeclined => 'अस्वीकार';

  @override
  String get histStatusNoShow => 'नहीं आए';

  @override
  String get histStatusFailed => 'विफल';

  @override
  String get histTagPickedFast => 'समय पर उठाया (≤15 सेकंड)';

  @override
  String get histTagPickedLate => 'देर से उठाया';

  @override
  String get histTagShort => 'छोटा सेशन (<2 मिनट)';

  @override
  String get histTagEndedCustomer => 'ग्राहक ने खत्म किया';

  @override
  String get histTagEndedYou => 'आपने खत्म किया';

  @override
  String get histTagEndedBalance => 'बैलेंस खत्म होने से बंद';

  @override
  String get histTagEndedDisconnect => 'कनेक्शन टूटा';

  @override
  String get histTagRemedy => 'उपाय सुझाया';

  @override
  String get histOpenKundali => 'कुंडली खोलें';

  @override
  String get histSendRemedy => 'उपाय भेजें';

  @override
  String get histChatAssistant => 'चैट असिस्टेंट';

  @override
  String get histOpenChat => 'चैट खोलें';

  @override
  String get dashActionHistory => 'इतिहास';

  @override
  String hostCallPublic(String name) {
    return '$name के साथ पब्लिक कॉल';
  }

  @override
  String hostCallPrivate(String name) {
    return '$name के साथ प्राइवेट कॉल';
  }

  @override
  String hostCallConnecting(String name) {
    return '$name जुड़ रहे हैं…';
  }

  @override
  String get hostCallPrivateHint =>
      'दर्शक आप दोनों में से किसी को नहीं सुन सकते';

  @override
  String get hostCallPublicHint => 'देखने वाले सभी आप दोनों को सुन रहे हैं';

  @override
  String get hostCallMute => 'म्यूट';

  @override
  String get hostCallUnmute => 'अनम्यूट';

  @override
  String get hostCallEnd => 'ख़त्म करें';

  @override
  String get hostCallSkip => 'छोड़ें';

  @override
  String hostCallWaiting(int count) {
    return '$count इंतज़ार में';
  }

  @override
  String get hostCallLineTitle => 'कॉल लाइन';

  @override
  String get hostCallLineEmpty => 'कोई इंतज़ार में नहीं है';

  @override
  String get hostCallRemove => 'हटाएँ';

  @override
  String get hostCallModePublic => 'पब्लिक';

  @override
  String get hostCallModePrivate => 'प्राइवेट';

  @override
  String get earnTabCycle => 'इस साइकिल';

  @override
  String earnNextPayout(String date) {
    return 'अगला पेआउट · $date';
  }

  @override
  String get earnEstimated => 'अनुमान — पेआउट वाले दिन पक्का होगा';

  @override
  String earnPaidEvery(int days) {
    return 'हर $days दिन में भुगतान';
  }

  @override
  String get earnFromTitle => 'कहाँ से आया';

  @override
  String get earnDeductionsTitle => 'कटौती का हिसाब';

  @override
  String get earnCustomersPaid => 'ग्राहकों ने दिया';

  @override
  String get earnPlatformFee => 'प्लेटफ़ॉर्म शुल्क';

  @override
  String get earnGstOnFee => 'प्लेटफ़ॉर्म शुल्क पर GST';

  @override
  String get earnGateway => 'गेटवे शुल्क';

  @override
  String get earnYourShare => 'आपका हिस्सा';

  @override
  String get earnTds => 'TDS';

  @override
  String get earnPayoutLine => 'पेआउट';

  @override
  String earnClearingNote(String amount) {
    return '$amount अभी रिफ़ंड अवधि में — अगली साइकिल में मिलेगा';
  }

  @override
  String earnOnHoldNote(String amount) {
    return '$amount रोका गया है';
  }

  @override
  String get earnNothingYet => 'इस साइकिल में अभी कोई कमाई नहीं';

  @override
  String earnItemsCount(int count) {
    return '$count आइटम';
  }

  @override
  String get earnSvcConsultation => 'कंसल्टेशन';

  @override
  String get earnSvcGift => 'गिफ़्ट';

  @override
  String get earnSvcPrediction => 'प्रेडिक्शन';

  @override
  String get earnSvcStore => 'स्टोर बिक्री';

  @override
  String get earnSvcRecommendation => 'स्टोर सुझाव कमीशन';

  @override
  String get earnSvcBonus => 'बोनस';

  @override
  String get earnSvcRefund => 'रिफ़ंड';

  @override
  String get earnSvcFine => 'जुर्माना';

  @override
  String get earnLiveCall => 'लाइव कॉल';

  @override
  String get earnStatusUpcoming => 'आने वाला';

  @override
  String get earnStatusClearing => 'रिफ़ंड अवधि में';

  @override
  String get earnStatusReady => 'तैयार';

  @override
  String get earnStatusOnHold => 'रोका गया';

  @override
  String get earnStatusProcessing => 'प्रोसेस हो रहा';

  @override
  String get earnStatusCredited => 'खाते में आ गया';

  @override
  String get earnStatusFailed => 'विफल';

  @override
  String earnClearsOn(String date) {
    return '$date को तैयार';
  }

  @override
  String earnMinutes(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String get earnViewItems => 'सभी आइटम देखें';

  @override
  String get salesTitle => 'आपके सुझाव से बिक्री';

  @override
  String salesCardBody(int count, String amount) {
    return '$count ऑर्डर · $amount कमाई';
  }

  @override
  String get salesEarned => 'कमाया';

  @override
  String get salesOnTheWay => 'आने वाला';

  @override
  String get salesEmpty => 'आपके सुझाव से अभी कोई बिक्री नहीं';

  @override
  String salesYourShare(String percent) {
    return 'आपका हिस्सा $percent%';
  }

  @override
  String get salesOwnProduct => 'आपका अपना प्रोडक्ट — स्टोर बिक्री में मिलेगा';

  @override
  String get salesStatusOrdered => 'ऑर्डर हुआ';

  @override
  String get salesStatusOnTheWay => 'रास्ते में';

  @override
  String get salesStatusDelivered => 'डिलीवर हुआ';

  @override
  String get salesStatusBooked => 'बुक हुआ';

  @override
  String get salesStatusPerformed => 'संपन्न हुआ';

  @override
  String get salesStatusCancelled => 'रद्द';

  @override
  String get salesStatusReturned => 'लौटाया गया';

  @override
  String get lwStepKind => 'क्या';

  @override
  String get lwStepPhotos => 'फ़ोटो';

  @override
  String get lwStepDescribe => 'विवरण';

  @override
  String get lwStepDetails => 'जानकारी';

  @override
  String get lwStepPrice => 'दाम';

  @override
  String get lwStepPreview => 'जाँचें';

  @override
  String lwStepOf(int n, int total) {
    return 'चरण $n / $total';
  }

  @override
  String get lwKindTitle => 'आप क्या लिस्ट कर रहे हैं?';

  @override
  String get lwKindProduct => 'प्रोडक्ट';

  @override
  String get lwKindProductHint =>
      'रुद्राक्ष, रत्न, यंत्र, सामग्री — ग्राहक को भेजा जाता है';

  @override
  String get lwKindService => 'सेवा';

  @override
  String get lwKindServiceHint => 'पूजा, हवन, चढ़ावा — आप उनके लिए करते हैं';

  @override
  String get lwCategoryTitle => 'कौन सी कैटेगरी?';

  @override
  String get lwTypeTitle => 'किस तरह का?';

  @override
  String get lwNoCategories => 'इसके लिए अभी कुछ उपलब्ध नहीं';

  @override
  String get lwPhotosTitle => 'फ़ोटो जोड़ें';

  @override
  String get lwPhotosBody =>
      'साफ़, रोशनी वाली फ़ोटो से बिक्री होती है। हर फ़ोटो चुनते ही अपलोड होती है। पहली फ़ोटो कवर है — क्रम बदलने के लिए दबाकर खींचें।';

  @override
  String lwUploading(int percent) {
    return '$percent%';
  }

  @override
  String get lwUploadFailed => 'नहीं गई — फिर से भेजने के लिए टैप करें';

  @override
  String get lwDescribeTitle => 'ग्राहकों को इसके बारे में बताएँ';

  @override
  String get lwVoiceHint => 'टाइप करने की जगह बोलने के लिए माइक दबाएँ';

  @override
  String get lwListening => 'सुन रहे हैं… रोकने के लिए टैप करें';

  @override
  String get lwVoiceUnavailable => 'इस फ़ोन पर बोलकर लिखना उपलब्ध नहीं';

  @override
  String lwClaimsFound(String words) {
    return 'ऐसे वादे हटाएँ: $words';
  }

  @override
  String get lwDetailsTitle => 'कुछ जानकारी';

  @override
  String get lwPriceTitleProduct => 'दाम और स्टॉक';

  @override
  String get lwPriceTitleService => 'पैकेज और दाम';

  @override
  String lwDiscount(int percent) {
    return '$percent% छूट';
  }

  @override
  String lwYouGet(String amount) {
    return 'आपको मिलेगा ≈ $amount';
  }

  @override
  String lwYouGetHint(String fee) {
    return 'प्लेटफ़ॉर्म शुल्क ($fee%) और उस पर GST के बाद';
  }

  @override
  String lwPackage(int n) {
    return 'पैकेज $n';
  }

  @override
  String get lwPackageName => 'पैकेज का नाम';

  @override
  String get lwPackageNames => 'संकल्प में नाम';

  @override
  String get lwPackageIncludes => 'क्या शामिल है';

  @override
  String get lwPackageIncludesHint => 'पूजा + वीडियो, प्रसाद…';

  @override
  String get lwPackageAdd => 'पैकेज जोड़ें';

  @override
  String get lwPackageRemove => 'पैकेज हटाएँ';

  @override
  String get lwPresetSingle => 'सिंगल';

  @override
  String get lwPresetFamily => 'फ़ैमिली';

  @override
  String get lwPresetGrand => 'ग्रैंड';

  @override
  String get lwPreviewTitle => 'ग्राहक को जैसा दिखेगा, वैसा जाँचें';

  @override
  String get lwEdit => 'बदलें';

  @override
  String lwFrom(String price) {
    return '$price से';
  }

  @override
  String get lwNext => 'आगे';

  @override
  String get lwBack => 'पीछे';

  @override
  String get lwSaving => 'सेव हो रहा…';

  @override
  String lwSavedAt(String time) {
    return 'सेव हुआ $time';
  }

  @override
  String get lwOffline => 'ऑफ़लाइन — इस फ़ोन पर रखा है';

  @override
  String get lwSaveFailed => 'सेव नहीं हुआ — फिर कोशिश करेंगे';

  @override
  String get lwSavedOnPhone => 'इस फ़ोन पर रखा है';

  @override
  String get lwRestored => 'आप जो लिख रहे थे, वह हमने रख लिया';

  @override
  String get lwNeedKind => 'प्रोडक्ट या सेवा चुनें';

  @override
  String get lwNeedCategory => 'कैटेगरी चुनें';

  @override
  String get lwNeedType => 'किस तरह का, चुनें';

  @override
  String get lwPhotosUploading => 'फ़ोटो अपलोड होने तक रुकें';

  @override
  String get lwFixProblems => 'कुछ चीज़ें ठीक करनी हैं — निशान लगा है';

  @override
  String get earnPaidEveryLabel => 'भुगतान हर';

  @override
  String earnDays(int days) {
    return '$days दिन';
  }

  @override
  String get homeScorecard => 'स्कोरकार्ड';

  @override
  String homeTodayLine(int sessions, String talk, String online) {
    String _temp0 = intl.Intl.pluralLogic(
      sessions,
      locale: localeName,
      other: '$sessions सेशन',
      one: '1 सेशन',
    );
    return '$_temp0 · $talk बातचीत · $online ऑनलाइन';
  }

  @override
  String dashProfileLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चीज़ें जोड़नी बाकी',
      one: '1 चीज़ जोड़नी बाकी',
    );
    return '$_temp0';
  }

  @override
  String liveCallPhotosTitle(String name) {
    return 'फ़ोटो · सिर्फ़ आप और $name देख सकते हैं';
  }

  @override
  String get liveCallPhotoCamera => 'फ़ोटो खींचें';

  @override
  String get liveCallPhotoGallery => 'गैलरी से चुनें';

  @override
  String get linkUnavailable => 'यह लिंक अब उपलब्ध नहीं है';

  @override
  String get remedySourceStore => 'हमारे स्टोर से';

  @override
  String get remedySourceMine => 'मेरी लिस्टिंग';

  @override
  String get remedyNewListing => 'नई लिस्टिंग';

  @override
  String get remedyEditForClient => 'इस ग्राहक के लिए बदलें';

  @override
  String get remedyPickCustomerFirst => 'पहले ग्राहक चुनें';

  @override
  String get remedyAfterApproval =>
      'टीम की मंज़ूरी मिलते ही यह आपके ग्राहक तक पहुँच जाएगा।';

  @override
  String get remedyQueued =>
      'सेव हो गया — मंज़ूरी मिलते ही ग्राहक को भेज दिया जाएगा';

  @override
  String get remedyStatusPending => 'मंज़ूरी बाकी';

  @override
  String remedyForClient(String name) {
    return '$name के लिए';
  }

  @override
  String get remedySetUpStore =>
      'अपनी रेमेडी सुझाने के लिए अपना स्टोर सेट करें।';

  @override
  String get remedyStoreSetUpAction => 'स्टोर सेट करें';

  @override
  String get remedyNoListings => 'अभी आपकी कोई लिस्टिंग नहीं है।';
}
