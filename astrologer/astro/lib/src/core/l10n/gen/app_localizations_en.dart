// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navHome => 'Home';

  @override
  String get navRequests => 'Requests';

  @override
  String get navEarnings => 'Earnings';

  @override
  String get navChats => 'Chats';

  @override
  String get navProfile => 'Profile';

  @override
  String get commonOffline => 'You are offline';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonSeeAll => 'See all';

  @override
  String get commonNotifications => 'Notifications';

  @override
  String get dashGreeting => 'Namaste,';

  @override
  String get presenceOnline => 'You\'re online';

  @override
  String get presenceBusy => 'You\'re in a session';

  @override
  String get presenceAway => 'You\'re away';

  @override
  String get presenceOffline => 'You\'re offline';

  @override
  String get presenceOnlineHint => 'Customers can reach you now';

  @override
  String get presenceOfflineHint => 'Go online to start receiving requests';

  @override
  String get presenceAllWaitingHint =>
      'Chat and calls are off until their next-online time';

  @override
  String presenceFollowersHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count followers are notified when you go online',
      one: '1 follower is notified when you go online',
    );
    return '$_temp0';
  }

  @override
  String get presenceGoOnline => 'Go online';

  @override
  String get presenceGoOffline => 'Go offline';

  @override
  String dashRequestsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count requests waiting',
      one: '1 request waiting',
    );
    return '$_temp0';
  }

  @override
  String get dashRequestsHint => 'Respond quickly — requests expire';

  @override
  String get dashReview => 'Review';

  @override
  String get channelChat => 'Chat';

  @override
  String get channelCall => 'Voice call';

  @override
  String get channelVideo => 'Video call';

  @override
  String get dashActiveTitle => 'Ongoing sessions';

  @override
  String get dashResume => 'Resume';

  @override
  String get dashEarningsTitle => 'Net earnings';

  @override
  String dashLastDays(int days) {
    return 'Last $days days';
  }

  @override
  String dashPeriodChip(int days) {
    return '${days}D';
  }

  @override
  String dashGross(String amount) {
    return 'Gross $amount';
  }

  @override
  String dashFee(String amount) {
    return 'Platform fee $amount';
  }

  @override
  String get dashAvailable => 'Available to pay out';

  @override
  String dashPending(String amount) {
    return '$amount clearing';
  }

  @override
  String get dashNoTrend =>
      'Your earnings chart appears after your first sessions';

  @override
  String get dashPerformance => 'Performance';

  @override
  String get dashStatSessions => 'Sessions';

  @override
  String dashStatSessionsSub(int count) {
    return '$count requested';
  }

  @override
  String get dashStatMinutes => 'Minutes';

  @override
  String get dashStatMinutesSub => 'Billed talk time';

  @override
  String get dashStatAcceptance => 'Acceptance';

  @override
  String get dashStatAcceptanceSub => 'Requests answered';

  @override
  String get dashStatRating => 'Rating';

  @override
  String dashStatRatingSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews',
      one: '1 review',
    );
    return '$_temp0';
  }

  @override
  String get dashStatRepeat => 'Repeat clients';

  @override
  String get dashStatRepeatSub => 'Came back for more';

  @override
  String get dashStatFollowers => 'Followers';

  @override
  String get dashStatFollowersSub => 'Notified when you\'re live';

  @override
  String get dashQuickActions => 'Quick actions';

  @override
  String get dashActionGoLive => 'Go live';

  @override
  String get dashActionPredictions => 'Predictions';

  @override
  String get dashActionRates => 'My rates';

  @override
  String get dashActionHours => 'Working hours';

  @override
  String get dashActionReviews => 'Reviews';

  @override
  String get dashActionPayouts => 'Payouts';

  @override
  String get dashProfileTitle => 'Profile strength';

  @override
  String get dashProfileHint => 'Complete profiles get more consultations';

  @override
  String get dashTipHeadline => 'Add a headline';

  @override
  String get dashTipBio => 'Write a detailed bio';

  @override
  String get dashTipBanner => 'Add a cover image';

  @override
  String get dashTipRates => 'Set your per-minute rates';

  @override
  String get dashTipLanguages => 'Add the languages you speak';

  @override
  String get dashTipSkills => 'Add at least 3 skills';

  @override
  String get dashLoadFailed => 'Couldn\'t load this section';

  @override
  String dashPerMin(String amount) {
    return '$amount/min';
  }

  @override
  String get requestsSubtitle => 'Respond before a request expires';

  @override
  String get requestsTabIncoming => 'Incoming';

  @override
  String get requestsTabActive => 'Active';

  @override
  String get requestsTabHistory => 'History';

  @override
  String get requestsAccept => 'Accept';

  @override
  String get requestsDecline => 'Decline';

  @override
  String requestsExpiresIn(int seconds) {
    return 'Expires in ${seconds}s';
  }

  @override
  String get requestsExpired => 'Expired';

  @override
  String get requestsEmptyOnlineTitle => 'Waiting for requests';

  @override
  String get requestsEmptyOnlineBody =>
      'You\'re online. New requests will appear here and pop up on your screen.';

  @override
  String get requestsActiveEmptyTitle => 'No live sessions';

  @override
  String get requestsActiveEmptyBody =>
      'Accepted requests stay here until the session ends.';

  @override
  String get requestsHistoryEmptyTitle => 'No completed sessions yet';

  @override
  String get requestsHistoryEmptyBody =>
      'Finished consultations and what you earned will show up here.';

  @override
  String requestsEarned(String amount) {
    return 'Earned $amount';
  }

  @override
  String requestsMinutes(int count) {
    return '$count min';
  }

  @override
  String get requestsLiveNow => 'Live now';

  @override
  String get requestsDeclineTitle => 'Why are you declining?';

  @override
  String get requestsDeclineBusy => 'Busy right now';

  @override
  String get requestsDeclineUnavailable => 'Not available';

  @override
  String get requestsDeclineExpertise => 'Outside my expertise';

  @override
  String get requestsActionFailed =>
      'Couldn\'t complete that. Please try again.';

  @override
  String requestsNewTitle(String channel) {
    return 'New $channel request';
  }

  @override
  String get requestsCustomerFallback => 'A customer';

  @override
  String get requestsLoadError => 'Couldn\'t load your requests';

  @override
  String get timeJustNow => 'Just now';

  @override
  String timeMinutesAgo(int n) {
    return '${n}m ago';
  }

  @override
  String timeHoursAgo(int n) {
    return '${n}h ago';
  }

  @override
  String get timeToday => 'Today';

  @override
  String get timeYesterday => 'Yesterday';

  @override
  String get statusRequested => 'Waiting';

  @override
  String get statusAccepted => 'Connecting';

  @override
  String get statusActive => 'Live';

  @override
  String get statusEnded => 'Completed';

  @override
  String get statusRejected => 'Declined';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get statusExpired => 'Missed';

  @override
  String get statusNoShow => 'No-show';

  @override
  String get statusFailed => 'Failed';

  @override
  String get detailTitle => 'Consultation';

  @override
  String get detailLoadError => 'Couldn\'t load this consultation.';

  @override
  String get detailQuestion => 'Their question';

  @override
  String get detailSession => 'Session';

  @override
  String get detailRequestedAt => 'Requested';

  @override
  String get detailDuration => 'Billed time';

  @override
  String get detailRate => 'Your rate';

  @override
  String get detailCustomerPaid => 'Customer paid';

  @override
  String get detailYouEarned => 'You earned';

  @override
  String get detailRating => 'Customer rating';

  @override
  String get detailKundali => 'Customer\'s kundali';

  @override
  String get detailOpenChat => 'Open conversation';

  @override
  String get chatsSearch => 'Search by name';

  @override
  String chatsSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unread messages',
      one: '1 unread message',
      zero: 'No unread messages',
    );
    return '$_temp0';
  }

  @override
  String get chatsRecent => 'Recent';

  @override
  String get chatsEmptyTitle => 'No conversations yet';

  @override
  String get chatsEmptyBody =>
      'Chats with your customers appear here once you accept a request.';

  @override
  String chatsNoMatch(String query) {
    return 'No chats match “$query”';
  }

  @override
  String get chatsLoadError => 'Couldn\'t load your chats';

  @override
  String get earnClearing => 'Clearing';

  @override
  String get earnLifetime => 'Lifetime';

  @override
  String earnCycle(int days, String fee) {
    return 'Paid every $days days · $fee% platform fee';
  }

  @override
  String get earnTabLedger => 'Ledger';

  @override
  String get earnTabPayouts => 'Payouts';

  @override
  String get earnTabDocuments => 'Documents';

  @override
  String get earnKindAll => 'All';

  @override
  String get earnKindConsultation => 'Consultations';

  @override
  String get earnKindGift => 'Gifts';

  @override
  String get earnKindPrediction => 'Predictions';

  @override
  String get earnKindStore => 'Store sales';

  @override
  String get earnKindAffiliate => 'Referral commission';

  @override
  String get earnKindBonus => 'Bonus';

  @override
  String get earnKindAdjustment => 'Adjustment';

  @override
  String earnEntryFee(String percent, String amount) {
    return '$percent% fee on $amount';
  }

  @override
  String earnEntryClears(String date) {
    return 'Clears $date';
  }

  @override
  String get earnEntryReady => 'Ready for payout';

  @override
  String get earnEntryPaid => 'Paid out';

  @override
  String get earnLedgerEmptyTitle => 'No earnings yet';

  @override
  String get earnLedgerEmptyBody =>
      'Every consultation, gift and prediction you complete is recorded here.';

  @override
  String get earnLedgerFilteredEmpty => 'Nothing in this category yet';

  @override
  String get earnPayoutsEmptyTitle => 'No payouts yet';

  @override
  String get earnPayoutsEmptyBody =>
      'Cleared earnings are sent to your bank account every payout cycle.';

  @override
  String get earnDocsEmptyTitle => 'No documents yet';

  @override
  String get earnDocsEmptyBody =>
      'Earnings statements and TDS certificates appear here after your payouts.';

  @override
  String get earnLoadError => 'Couldn\'t load this list';

  @override
  String get payoutStatusPending => 'Scheduled';

  @override
  String get payoutStatusProcessing => 'Processing';

  @override
  String get payoutStatusPaid => 'Paid';

  @override
  String get payoutStatusFailed => 'Failed';

  @override
  String get payoutStatusOnHold => 'On hold';

  @override
  String get payoutStatusCancelled => 'Cancelled';

  @override
  String payoutEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count earnings',
      one: '1 earning',
    );
    return '$_temp0';
  }

  @override
  String payoutPaidOn(String date) {
    return 'Paid $date';
  }

  @override
  String get docKindCustomerInvoice => 'Customer invoice';

  @override
  String get docKindAstrologerInvoice => 'Earnings statement';

  @override
  String get docKindTds => 'TDS certificate';

  @override
  String get docKindGst => 'GST invoice';

  @override
  String get docKindCreditNote => 'Credit note';

  @override
  String get docKindStore => 'Store tax invoice';

  @override
  String docTax(String amount) {
    return 'Tax $amount';
  }

  @override
  String get docDownloadFailed => 'Couldn\'t download this document';

  @override
  String get payoutTitle => 'Payout';

  @override
  String get payoutLoadError => 'Couldn\'t load this payout.';

  @override
  String get payoutBreakdown => 'Breakdown';

  @override
  String get payoutGross => 'Your earnings';

  @override
  String get payoutTds => 'TDS deducted';

  @override
  String get payoutOther => 'Other deductions';

  @override
  String get payoutNet => 'Sent to your bank';

  @override
  String get payoutTimeline => 'Status';

  @override
  String get payoutStepScheduled => 'Payout scheduled';

  @override
  String get payoutStepInitiated => 'Bank transfer started';

  @override
  String get payoutStepPaid => 'Credited to your bank';

  @override
  String get payoutStepFailed => 'Transfer failed';

  @override
  String get payoutStepOnHold => 'On hold — our team is reviewing it';

  @override
  String get payoutStepCancelled => 'Payout cancelled';

  @override
  String get payoutUtr => 'Bank reference (UTR)';

  @override
  String get payoutCopied => 'Copied';

  @override
  String get payoutIncluded => 'Included earnings';

  @override
  String get payoutCopy => 'Copy';

  @override
  String get commonSave => 'Save';

  @override
  String get commonSaved => 'Saved';

  @override
  String get commonSaveFailed => 'Couldn\'t save. Please try again.';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonRequired => 'Required';

  @override
  String get commonLoadFailed => 'Couldn\'t load this page';

  @override
  String get verifUnverified => 'Not verified';

  @override
  String get verifSubmitted => 'Under review';

  @override
  String get verifVerified => 'Verified';

  @override
  String get verifFeatured => 'Featured';

  @override
  String get verifUnverifiedHint =>
      'Submit your documents to earn the verified badge.';

  @override
  String get verifSubmittedHint =>
      'Our team is reviewing your documents. This usually takes 1–2 days.';

  @override
  String get verifVerifiedHint =>
      'Your identity is verified. Customers see a verified badge on your profile.';

  @override
  String get profileStatYears => 'Years';

  @override
  String get profileChangePhoto => 'Change photo';

  @override
  String get profilePhotoUpdated => 'Photo updated';

  @override
  String get profilePhotoFailed => 'Couldn\'t update your photo';

  @override
  String get profileGroupPractice => 'Your practice';

  @override
  String get profileGroupGrowth => 'Grow';

  @override
  String get profileGroupAccount => 'Account';

  @override
  String get profileGroupSupport => 'Help & legal';

  @override
  String get profileEdit => 'Edit profile';

  @override
  String get profileEditSub => 'Cover, bio, expertise and languages';

  @override
  String get profileRates => 'Rates';

  @override
  String get profileRatesSub => 'What customers pay per minute';

  @override
  String get profileHours => 'Availability & hours';

  @override
  String get profileHoursSub => 'Consultation types and weekly schedule';

  @override
  String get profileGoLiveSub => 'Broadcast to your followers';

  @override
  String get profilePredictionsSub => 'Write the forecasts customers ordered';

  @override
  String get profileFeatured => 'Featured slots';

  @override
  String get profileFeaturedSub => 'Get promoted in the customer app';

  @override
  String get profileKyc => 'KYC & bank';

  @override
  String get profileKycSub => 'Verification documents and payout account';

  @override
  String get profileLanguage => 'App language';

  @override
  String get profileHelp => 'Help centre';

  @override
  String get profileContact => 'Contact support';

  @override
  String get profileTerms => 'Terms of service';

  @override
  String get profilePrivacy => 'Privacy policy';

  @override
  String get profileLogout => 'Log out';

  @override
  String get profileLogoutTitle => 'Log out?';

  @override
  String get profileLogoutBody =>
      'You\'ll need to sign in again with your phone number.';

  @override
  String profileVersion(String version) {
    return 'Version $version';
  }

  @override
  String get editCover => 'Profile cover';

  @override
  String get editCoverHint =>
      'Shown behind your photo on your public profile. Wide images (about 3:1) work best.';

  @override
  String get editCoverChange => 'Change cover';

  @override
  String get editCoverRemove => 'Remove';

  @override
  String get editCoverFailed =>
      'Couldn\'t upload the cover. Use a JPG or PNG under 5 MB.';

  @override
  String get editAbout => 'About you';

  @override
  String get editDisplayName => 'Display name';

  @override
  String get editHeadline => 'Headline';

  @override
  String get editHeadlineHint => 'e.g. Vedic astrologer · Career & marriage';

  @override
  String get editBio => 'Bio';

  @override
  String get editBioHint => 'Tell customers about your approach and experience';

  @override
  String editBioShort(int count) {
    return '$count more characters for a strong bio';
  }

  @override
  String get editYears => 'Years of experience';

  @override
  String get editExpertise => 'Expertise';

  @override
  String get editExpertiseHint =>
      'Tap to select. Long-press a selected skill to make it primary.';

  @override
  String get editPrimary => 'Primary';

  @override
  String get editLanguages => 'Languages you speak';

  @override
  String get editDiscardTitle => 'Discard changes?';

  @override
  String get editDiscard => 'Discard';

  @override
  String get editKeepEditing => 'Keep editing';

  @override
  String get ratesSubtitle =>
      'What customers pay per minute. Changes apply to new sessions.';

  @override
  String ratesYouEarn(String amount, String fee) {
    return 'You earn about $amount/min after the $fee% platform fee';
  }

  @override
  String get hoursChannels => 'Consultation types';

  @override
  String get hoursChannelsHint =>
      'Customers can only request the types you accept.';

  @override
  String get hoursNeedChannel => 'Keep at least one consultation type on';

  @override
  String get hoursSchedule => 'Weekly schedule';

  @override
  String get hoursScheduleHint =>
      'Shown to customers as your usual hours. You still go online yourself.';

  @override
  String get hoursOff => 'Off';

  @override
  String get hoursCopyToAll => 'Copy to all days';

  @override
  String get hoursInvalid => 'End time must be after start time';

  @override
  String reviewsBasedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Based on $count reviews',
      one: 'Based on 1 review',
    );
    return '$_temp0';
  }

  @override
  String get reviewsFilterUnreplied => 'Needs reply';

  @override
  String get reviewsFilterLow => '3★ and below';

  @override
  String get reviewsFilterTop => '5★';

  @override
  String get reviewsReply => 'Reply';

  @override
  String get reviewsYourReply => 'Your reply';

  @override
  String get reviewsReplyHint =>
      'Thank them or respond to their feedback. Replies are public.';

  @override
  String get reviewsPost => 'Post reply';

  @override
  String get reviewsReplyFailed => 'Couldn\'t post your reply';

  @override
  String get reviewsPending => 'Awaiting moderation';

  @override
  String get reviewsHidden => 'Hidden';

  @override
  String get reviewsAnonymous => 'Customer';

  @override
  String get reviewsEmptyTitle => 'No reviews yet';

  @override
  String get reviewsEmptyBody =>
      'Customers can rate you after each consultation.';

  @override
  String get reviewsNoMatch => 'No reviews match this filter';

  @override
  String reviewsHelpful(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people found this helpful',
      one: '1 person found this helpful',
    );
    return '$_temp0';
  }

  @override
  String get kycStatus => 'Verification';

  @override
  String get kycPan => 'PAN card';

  @override
  String get kycPanHint => 'Re-submit if your PAN changed or was flagged.';

  @override
  String get kycPanLabel => 'PAN number';

  @override
  String get kycPanInvalid => 'Enter a valid PAN, e.g. ABCDE1234F';

  @override
  String get kycSubmit => 'Submit';

  @override
  String get kycSubmitted => 'Submitted for verification';

  @override
  String get kycPhoto => 'Identity photo';

  @override
  String get kycPhotoHint => 'A clear, recent photo of your face.';

  @override
  String get kycUploadPhoto => 'Upload photo';

  @override
  String get kycCertificate => 'Certificates';

  @override
  String get kycCertificateHint =>
      'Astrology qualifications build trust and help you get featured.';

  @override
  String get kycUploadCertificate => 'Upload certificate';

  @override
  String get kycBank => 'Payout bank account';

  @override
  String get kycBankHint =>
      'Your earnings are paid to this account. Changes are verified before your next payout.';

  @override
  String get kycHolder => 'Account holder name';

  @override
  String get kycAccount => 'Account number';

  @override
  String get kycAccountConfirm => 'Re-enter account number';

  @override
  String get kycAccountMismatch => 'Account numbers don\'t match';

  @override
  String get kycIfsc => 'IFSC code';

  @override
  String get kycIfscInvalid => 'Enter a valid IFSC, e.g. HDFC0001234';

  @override
  String get kycBankName => 'Bank name (optional)';

  @override
  String get kycBankSave => 'Update bank account';

  @override
  String get kycBankSaved => 'Bank account updated';

  @override
  String get featIntro =>
      'Appear in prime spots of the customer app. Our team reviews each request; the fee is deducted from your earnings once it\'s approved.';

  @override
  String get featHomeHero => 'Home spotlight';

  @override
  String get featHomeHeroSub => 'Top of the customer home screen';

  @override
  String get featCategoryTop => 'Top of a category';

  @override
  String get featCategoryTopSub => 'First in one expertise\'s list';

  @override
  String get featSearchBoost => 'Search boost';

  @override
  String get featSearchBoostSub => 'Higher in search and astrologer lists';

  @override
  String featPerDay(String amount) {
    return '$amount/day';
  }

  @override
  String get featRequest => 'Request a slot';

  @override
  String get featDates => 'Dates';

  @override
  String get featPickDates => 'Choose dates';

  @override
  String featMaxDays(int days) {
    return 'Up to $days days per slot';
  }

  @override
  String get featCategory => 'Category';

  @override
  String featTotal(String amount, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return '$amount for $_temp0';
  }

  @override
  String get featSend => 'Send request';

  @override
  String get featSent => 'Request sent. We\'ll notify you once it\'s reviewed.';

  @override
  String get featMine => 'Your slots';

  @override
  String get featEmpty => 'You haven\'t requested any slots yet';

  @override
  String get featStatusRequested => 'Under review';

  @override
  String get featStatusScheduled => 'Scheduled';

  @override
  String get featStatusExpired => 'Ended';

  @override
  String get notifMarkAll => 'Mark all read';

  @override
  String get notifMarkRead => 'Mark read';

  @override
  String get notifFilterUnread => 'Unread';

  @override
  String get notifEmptyTitle => 'You\'re all caught up';

  @override
  String get notifEmptyBody =>
      'Requests, payouts and reviews will show up here.';

  @override
  String get notifUnreadEmpty => 'No unread notifications';

  @override
  String get notifLoadError => 'Couldn\'t load notifications';

  @override
  String get obTitle => 'Become a TalkAcharya astrologer';

  @override
  String obWelcome(String name) {
    return 'Welcome, $name';
  }

  @override
  String get obWelcomeBody =>
      'Complete these steps and submit your profile. Most astrologers finish in about 10 minutes.';

  @override
  String get obStepProfile => 'Your profile';

  @override
  String get obStepProfileSub => 'Headline, bio and experience';

  @override
  String get obStepExpertise => 'Expertise & languages';

  @override
  String get obStepExpertiseSub => 'What you practise and speak';

  @override
  String get obStepIdentity => 'Identity verification';

  @override
  String get obStepIdentitySub => 'PAN and a clear photo';

  @override
  String get obStepBank => 'Payout account';

  @override
  String get obStepBankSub => 'Where we send your earnings';

  @override
  String get obStepReview => 'Review & submit';

  @override
  String get obStepReviewSub => 'Send your profile to our team';

  @override
  String obProgress(int done, int total) {
    return '$done of $total done';
  }

  @override
  String get obStart => 'Get started';

  @override
  String get obContinue => 'Continue';

  @override
  String get obRejectedTitle => 'Your application needs changes';

  @override
  String get obRejectedHint => 'Update your profile and submit again.';

  @override
  String get obReviewTitle => 'Application under review';

  @override
  String get obReviewBody =>
      'Our team is verifying your profile and documents. You\'ll get a notification as soon as it\'s approved — usually within 1–2 business days.';

  @override
  String get obReviewSubmitted => 'Application submitted';

  @override
  String get obReviewChecking => 'Profile & document check';

  @override
  String get obReviewLive => 'Start consulting on TalkAcharya';

  @override
  String get obCheckStatus => 'Check status';

  @override
  String get obSuspendedTitle => 'Account suspended';

  @override
  String get obSuspendedBody =>
      'Your astrologer account is suspended. Contact support to understand why and how to reinstate it.';

  @override
  String get obNotAstroTitle => 'Not an astrologer account';

  @override
  String get obNotAstroBody =>
      'This phone number isn\'t registered as an astrologer. If you think this is a mistake, contact support.';

  @override
  String get wizTitle => 'Set up your profile';

  @override
  String wizStepOf(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get wizNext => 'Save & continue';

  @override
  String get wizBack => 'Back';

  @override
  String get wizProfileIntro =>
      'This is what customers read before they consult you.';

  @override
  String get wizBioRequired => 'Tell customers a little about yourself';

  @override
  String get wizEmail => 'Email address';

  @override
  String get wizEmailRequired => 'Enter your email address';

  @override
  String get wizEmailInvalid => 'Enter a valid email address';

  @override
  String get avatarEditTitle => 'Edit profile photo';

  @override
  String get avatarCropHint =>
      'Drag to position your photo inside the circle. Use the slider to zoom.';

  @override
  String get avatarEraseHint =>
      'Brush over the background to make it transparent. Use Undo to restore the last stroke.';

  @override
  String get avatarBrushSize => 'Brush size';

  @override
  String get avatarZoom => 'Zoom';

  @override
  String get avatarUndo => 'Undo';

  @override
  String get avatarBackToCrop => 'Clear and crop again';

  @override
  String get avatarRotate => 'Rotate';

  @override
  String get avatarEraseBackground => 'Erase background';

  @override
  String get wizExpertiseIntro =>
      'Pick the areas you consult on and the languages you speak.';

  @override
  String get wizPickSkill => 'Choose at least one expertise';

  @override
  String get wizPickLanguage => 'Choose at least one language';

  @override
  String get wizIdentityIntro =>
      'We verify every astrologer to keep customers safe. Your documents are never shown publicly.';

  @override
  String get wizPanDone => 'PAN submitted';

  @override
  String get wizPhotoDone => 'Photo submitted';

  @override
  String get wizReplace => 'Replace';

  @override
  String get wizPhotoRequired => 'Upload a photo to continue';

  @override
  String get wizBankIntro =>
      'Your earnings are paid to this account after each payout cycle.';

  @override
  String get wizBankDone => 'Bank account added';

  @override
  String get wizBankUpdate => 'Update details';

  @override
  String get wizReviewIntro =>
      'Check that everything is complete, then submit. Our team usually reviews within 1–2 business days.';

  @override
  String get wizSubmit => 'Submit for review';

  @override
  String get wizGapBank => 'Bank account';

  @override
  String get wizStillMissing => 'Complete the highlighted items first';

  @override
  String get wizFix => 'Fix';

  @override
  String get wizSubmitted => 'Profile submitted!';

  @override
  String roomWaiting(String name) {
    return 'Waiting for $name to join…';
  }

  @override
  String get roomEnd => 'End';

  @override
  String get roomEndTitle => 'End this consultation?';

  @override
  String get roomEndBody =>
      'The customer stops being billed and the chat closes.';

  @override
  String get roomCallEndBody =>
      'The customer stops being billed when the call ends.';

  @override
  String get roomEndFailed => 'Couldn\'t end the consultation';

  @override
  String get roomLowBalance => 'Customer\'s balance is low — wrap up soon';

  @override
  String roomRunway(int minutes) {
    return '≈$minutes min left';
  }

  @override
  String get roomTranslate => 'Auto-translate';

  @override
  String get roomComposerHint => 'Type your reply';

  @override
  String get roomLoadError => 'Couldn\'t open this consultation';

  @override
  String get roomEndedTitle => 'Consultation complete';

  @override
  String roomEndedBody(String name) {
    return 'Thank you for guiding $name.';
  }

  @override
  String get roomNotHeldBody =>
      'This consultation didn\'t take place, so nothing was billed.';

  @override
  String get roomBackToRequests => 'Back to requests';

  @override
  String get sharedTitle => 'Shared by the customer';

  @override
  String get sharedNone => 'No birth details shared';

  @override
  String get sharedNoneHint =>
      'Ask the customer to share their birth details to read the chart.';

  @override
  String get sharedTimeUnknown => 'Birth time not known';

  @override
  String get sharedViewMatch => 'View match report';

  @override
  String get sharedMatchTitle => 'Kundali match';

  @override
  String sharedPoints(String points, String max) {
    return '$points of $max guna';
  }

  @override
  String get sharedNew => 'The customer shared new details';

  @override
  String get sharedAvailable => 'Birth details shared';

  @override
  String get matchReportTitle => 'Match report';

  @override
  String get matchKootas => 'Guna table';

  @override
  String get matchDoshas => 'Doshas';

  @override
  String get matchDoshaNadi => 'Nadi dosha';

  @override
  String get matchDoshaBhakoot => 'Bhakoot dosha';

  @override
  String get matchDoshaGana => 'Gana dosha';

  @override
  String get matchNoDoshas => 'No major doshas';

  @override
  String get matchLoadError => 'Couldn\'t load the match report';

  @override
  String sessionLiveBanner(String name) {
    return 'Live with $name';
  }

  @override
  String get sessionReturn => 'Return';

  @override
  String get liveSendPhoto => 'Send a photo';

  @override
  String get livePhotoFailed => 'Couldn\'t send the photo';

  @override
  String get livePhotoLabel => 'Photo';

  @override
  String get errGeneric => 'Something went wrong. Please try again.';

  @override
  String get errNetwork => 'Could not reach the server. Check your connection.';

  @override
  String get errTimeout => 'The server took too long to respond.';

  @override
  String get errSession => 'Your session expired. Please sign in again.';

  @override
  String get errForbidden => 'You don\'t have access to this.';

  @override
  String get errNotFound =>
      'We couldn\'t find this — it may have been removed.';

  @override
  String get errServer =>
      'Our server ran into a problem. Please try again shortly.';

  @override
  String get errRateLimited =>
      'Too many attempts. Please wait a little and try again.';

  @override
  String get errOtpInvalid => 'The code is incorrect or has expired.';

  @override
  String get errOtpMaxAttempts =>
      'Too many wrong attempts. Request a new code.';

  @override
  String get errAuthWrongApp =>
      'This number is registered for the other TalkAcharya app.';

  @override
  String get callMinimize => 'Minimize';

  @override
  String get callTapToReturn => 'Tap to return to the call';

  @override
  String get callWaiting => 'Waiting…';

  @override
  String get profileSounds => 'Sounds';

  @override
  String get profileSoundsDesc => 'Ringtone, call and chat tones';

  @override
  String get profileHapticFeedback => 'Vibration';

  @override
  String get profileHapticFeedbackDesc => 'Vibrate on buttons and alerts';

  @override
  String get profileSoundVibration => 'Sound & vibration';

  @override
  String get profileSoundVibrationSub => 'Ringtone, tones and vibration';

  @override
  String get roomViewSummary => 'Summary';

  @override
  String get callVideoPausedWeak => 'Video paused — weak connection';

  @override
  String get roomFollowUpOpen => 'Free follow-up — replies are not charged';

  @override
  String roomFollowUpHours(int hours) {
    return 'Free follow-up open for ${hours}h more';
  }

  @override
  String roomFollowUpMinutes(int minutes) {
    return 'Free follow-up open for $minutes min more';
  }

  @override
  String get roomFollowUpHint => 'Reply (free follow-up)';

  @override
  String get chatsFollowUpOpen => 'Free follow-up open';

  @override
  String chatsYouPrefix(String body) {
    return 'You: $body';
  }

  @override
  String get quickReplies => 'Quick replies';

  @override
  String get quickRepliesHint => 'Tap to put one in the box';

  @override
  String get quickRepliesAdd => 'New quick reply';

  @override
  String get quickRepliesNewHint => 'Something you type often';

  @override
  String get quickRepliesDelete => 'Delete';

  @override
  String get quickRepliesSaveFailed => 'Could not save that reply.';

  @override
  String get commonClose => 'Close';

  @override
  String get roomCustomerToppingUp =>
      'Customer is adding money — session held, not billing';

  @override
  String liveWaitingCount(int count) {
    return '$count waiting';
  }

  @override
  String get liveWaitingTooltip =>
      'Viewers who want a private reading — they\'re in your queue';

  @override
  String get callPoorConnection => 'Weak connection';

  @override
  String get callPeerPoorConnection => 'Customer\'s connection is weak';

  @override
  String get callBothPoorConnection => 'Weak connection on both sides';

  @override
  String get callShowChart => 'Chart';

  @override
  String get callHideChart => 'Hide chart';

  @override
  String get roomSearch => 'Search';

  @override
  String get roomSearchHint => 'Search this conversation';

  @override
  String get roomSearchEmpty => 'Nothing found';

  @override
  String get earnTabGifts => 'Gifts';

  @override
  String get earnGiftsEmptyTitle => 'No gifts yet';

  @override
  String get earnGiftsEmptyBody =>
      'Gifts sent during your live streams and consultations show up here.';

  @override
  String get earnGiftFromLive => 'Live stream';

  @override
  String get earnGiftFromConsultation => 'Consultation';

  @override
  String get roomDownloadTranscript => 'Save this conversation';

  @override
  String get predQueueTitle => 'Prediction queue';

  @override
  String get predQueueSubtitle => 'Forecasts waiting to be written';

  @override
  String get predQueueEmptyTitle => 'Nothing waiting';

  @override
  String get predQueueEmptyBody => 'New prediction requests will show up here.';

  @override
  String get predWorkTitle => 'Write forecast';

  @override
  String get predWorkTitleField => 'Title';

  @override
  String get predWorkBodyField => 'Forecast';

  @override
  String predWorkWords(int count) {
    return '$count words';
  }

  @override
  String get predWorkSaving => 'Saving…';

  @override
  String get predWorkSaved => 'Saved';

  @override
  String get predWorkClaim => 'Claim';

  @override
  String get predWorkRelease => 'Release';

  @override
  String get predWorkDelivered => 'Delivered';

  @override
  String get predWorkDeliver => 'Deliver forecast';

  @override
  String get goLiveTitle => 'Go live';

  @override
  String get goLiveSubtitle => 'Broadcast to anyone browsing the Live tab';

  @override
  String get goLiveStillLive => 'Still live — rejoin to keep broadcasting';

  @override
  String get goLiveScheduled => 'Scheduled — start when you are ready';

  @override
  String get goLiveRejoin => 'Rejoin';

  @override
  String get goLiveStart => 'Start';

  @override
  String get goLiveNewSession => 'Start a new session';

  @override
  String get goLiveTitleField => 'What is this session about?';

  @override
  String get goLiveTitleHint => 'e.g. Evening Q&A — career questions';

  @override
  String get goLiveHelp =>
      'Viewers see this title in the app. Your camera and microphone turn on as soon as you go live.';

  @override
  String get goLiveStarting => 'Starting…';

  @override
  String get goLivePast => 'Past sessions';

  @override
  String goLivePeak(int count) {
    return '$count peak';
  }

  @override
  String goLiveJoined(int count) {
    return '$count joined';
  }

  @override
  String goLiveGifts(String currency, String amount) {
    return '$currency $amount in gifts';
  }

  @override
  String get kundaliTitle => 'Kundali';

  @override
  String kundaliTitleFor(String name) {
    return '$name\'s kundali';
  }

  @override
  String get kundaliTabCharts => 'Charts';

  @override
  String get kundaliTabPlanets => 'Planets';

  @override
  String get kundaliTabDasha => 'Dasha';

  @override
  String get kundaliTabYogas => 'Yogas';

  @override
  String get kundaliTabDoshas => 'Doshas';

  @override
  String get kundaliTabOverview => 'Overview';

  @override
  String get kundaliTabRemedies => 'Remedies';

  @override
  String get kundaliTabBhava => 'Bhava';

  @override
  String get kundaliTabGochar => 'Gochar';

  @override
  String get kundaliTabNumbers => 'Numbers';

  @override
  String get kundaliTabAdvanced => 'Advanced';

  @override
  String get hostEndTitle => 'End the session?';

  @override
  String get hostStayLive => 'Stay live';

  @override
  String get hostEndSession => 'End session';

  @override
  String get hostEnd => 'End';

  @override
  String get hostChatHint => 'Answer your viewers…';

  @override
  String get hostSlowMode => 'Slow mode';

  @override
  String get hostSlowModeBody => 'How long a viewer must wait between messages';

  @override
  String get hostPin => 'Pin this message';

  @override
  String get hostHide => 'Hide this message';

  @override
  String get hostRemove => 'Remove this viewer';

  @override
  String get hostRemoveBody => 'They cannot rejoin or chat on this stream';

  @override
  String get otpResend => 'Resend code';

  @override
  String get kundaliAllCharts => 'All charts — D1 to D60';

  @override
  String get kundaliNoYogas => 'No notable yogas found.';

  @override
  String get kundaliNoData => 'No data';

  @override
  String predWorkTooShort(int min, int count) {
    return 'Needs at least $min words ($count so far).';
  }

  @override
  String get authTitle => 'Welcome, Acharya';

  @override
  String get authSubtitle =>
      'Sign in with your mobile number to reach the people waiting for your guidance.';

  @override
  String get authPhoneLabel => 'MOBILE NUMBER';

  @override
  String get authPhoneHint => '10-digit number';

  @override
  String get authContinue => 'Continue';

  @override
  String get authLegalBefore => 'I agree to the ';

  @override
  String get authLegalTerms => 'Terms of Service';

  @override
  String get authLegalBetween => ' and the ';

  @override
  String get authLegalPrivacy => 'Privacy Policy';

  @override
  String get authLegalAfter => '.';

  @override
  String get authLegalUnavailable => 'Could not open that page right now.';

  @override
  String get otpTitle => 'Enter the code';

  @override
  String otpSentTo(String phone) {
    return 'Sent to $phone';
  }

  @override
  String get otpChangeNumber => 'Change';

  @override
  String get otpVerify => 'Verify';

  @override
  String otpResendIn(int seconds) {
    return 'Resend in ${seconds}s';
  }

  @override
  String otpDevMode(String code) {
    return 'Dev mode — the code is $code';
  }

  @override
  String get callAudio => 'Audio';

  @override
  String get callEarpiece => 'Phone';

  @override
  String get callWiredHeadset => 'Headset';

  @override
  String get callBluetooth => 'Bluetooth';

  @override
  String get chatMute => 'Mute notifications';

  @override
  String get chatUnmute => 'Unmute notifications';

  @override
  String get chatArchive => 'Archive chat';

  @override
  String get chatUnarchive => 'Move out of archive';

  @override
  String get chatArchivedTitle => 'Archived';

  @override
  String chatArchivedRow(int count) {
    return 'Archived ($count)';
  }

  @override
  String chatBlock(String name) {
    return 'Block $name';
  }

  @override
  String chatUnblock(String name) {
    return 'Unblock $name';
  }

  @override
  String chatBlockConfirmTitle(String name) {
    return 'Block $name?';
  }

  @override
  String get chatBlockConfirmYes => 'Block';

  @override
  String chatBlockedByMe(String name) {
    return 'You blocked $name.';
  }

  @override
  String get chatBlockedByThem =>
      'Messages are turned off in this conversation.';

  @override
  String get chatMoreOptions => 'More options';

  @override
  String chatBlockConfirmBody(String name) {
    return 'Neither of you will be able to send messages here, and $name won\'t be able to book you until you unblock them.';
  }

  @override
  String get sessionChat => 'Chat';

  @override
  String get sessionVoice => 'Voice call';

  @override
  String get sessionVideo => 'Video call';

  @override
  String roomLiveNow(String session) {
    return '$session in progress';
  }

  @override
  String astroEarnedSoFar(String amount) {
    return '$amount earned so far';
  }

  @override
  String astroEndedEarned(String amount, int minutes) {
    return 'You earned $amount · $minutes min';
  }

  @override
  String astroCustomerRated(String name, int rating) {
    return '$name rated this session $rating/5';
  }

  @override
  String get astroNotRatedYet => 'Not rated yet';

  @override
  String astroRequestInRoom(String name, String session) {
    return '$name is asking for a $session';
  }

  @override
  String astroThreadClosed(String name) {
    return 'Consultation ended. $name can start a new one any time.';
  }

  @override
  String sysRequested(String session) {
    return '$session requested';
  }

  @override
  String get sysAccepted => 'You picked up · connecting';

  @override
  String sysStarted(String session) {
    return '$session started';
  }

  @override
  String sysEnded(String session, int minutes) {
    return '$session ended · $minutes min';
  }

  @override
  String sysEndedPlain(String session) {
    return '$session ended';
  }

  @override
  String get sysRejected => 'You declined the request';

  @override
  String sysCancelled(String name) {
    return '$name cancelled the request';
  }

  @override
  String get sysExpired => 'Request not answered in time';

  @override
  String sysNoShow(String session) {
    return '$session didn\'t connect';
  }

  @override
  String sysEndingSoon(String name) {
    return '$name\'s balance is running low';
  }

  @override
  String get presenceOnBreak => 'On a break';

  @override
  String get presenceOnBreakHint =>
      'You\'ll be back online by yourself when it ends';

  @override
  String clubTitle(String club) {
    return 'You\'re in the $club club';
  }

  @override
  String get clubTitleNone => 'Your first club is within reach';

  @override
  String clubProjection(String amount) {
    return 'On pace for $amount this month';
  }

  @override
  String clubNeedToday(String amount, String club) {
    return 'Earn $amount more today to stay on pace for the $club club.';
  }

  @override
  String clubOnTrack(String club) {
    return 'Today\'s target is met — the $club club is next. Keep going.';
  }

  @override
  String get clubTop => 'You\'re in the top club. Outstanding work.';

  @override
  String get todayTitle => 'Today\'s earnings';

  @override
  String get todaySub => 'After platform fee';

  @override
  String get todayHide => 'Hide amounts';

  @override
  String get todayShow => 'Show amounts';

  @override
  String get todayViewEarnings => 'View earnings';

  @override
  String get todaySessions => 'Sessions';

  @override
  String get todayTalkTime => 'Talk time';

  @override
  String get todayOnline => 'Online';

  @override
  String scoreTitle(int days) {
    return 'Last $days days';
  }

  @override
  String scoreUpdated(String time) {
    return 'Updated $time';
  }

  @override
  String get scoreOpen => 'Open performance dashboard';

  @override
  String get perfOnlineShort => 'Online\nper day';

  @override
  String get perfSessionShort => 'Average\nsession';

  @override
  String get perfFirstRepeatShort => 'First-time\nrepeat';

  @override
  String get perfLoyalShort => 'Loyal\ncustomers';

  @override
  String perfHoursMinutes(int h, int m) {
    return '${h}h ${m}m';
  }

  @override
  String perfMinutesSeconds(int m, int s) {
    return '${m}m ${s}s';
  }

  @override
  String perfSeconds(int s) {
    return '${s}s';
  }

  @override
  String perfHours(int h) {
    return '${h}h';
  }

  @override
  String perfMinutes(int m) {
    return '${m}m';
  }

  @override
  String get breakTitle => 'Take a break';

  @override
  String breakLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count breaks left today',
      one: '1 break left today',
    );
    return '$_temp0';
  }

  @override
  String get breakNoneLeft => 'No breaks left today';

  @override
  String get breakButton => 'Take a break';

  @override
  String get breakSheetTitle => 'How long do you need?';

  @override
  String get breakInfo =>
      'Customers won\'t be able to reach you during the break. You come back online by yourself when it ends — no need to switch anything on.';

  @override
  String breakMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get breakStart => 'Start break';

  @override
  String get breakOnTitle => 'On a break';

  @override
  String breakBackIn(String time) {
    return 'Back online in $time';
  }

  @override
  String get breakResume => 'I\'m back';

  @override
  String get loyalTitle => 'Loyal customers';

  @override
  String loyalBody(int days, int minutes) {
    return 'Customers who came back in the last $days days and spent $minutes+ minutes with you.';
  }

  @override
  String get loyalWinBack => 'See who\'s gone quiet';

  @override
  String get dashTools => 'Tools';

  @override
  String get dashActionPerformance => 'Performance';

  @override
  String get dashActionWinBack => 'Win back';

  @override
  String get dashActionChats => 'Chat history';

  @override
  String get dashActionRequests => 'Requests';

  @override
  String get dashActionBoost => 'Boost profile';

  @override
  String get dashActionAlerts => 'Notifications';

  @override
  String get perfTitle => 'Performance';

  @override
  String perfSubtitle(int days) {
    return 'Last $days days, compared with the $days before.';
  }

  @override
  String get perfFocusTitle => 'Where to focus';

  @override
  String get perfLegendLow => 'Needs work';

  @override
  String get perfLegendMid => 'Moderate';

  @override
  String get perfLegendGood => 'Good';

  @override
  String get perfVerdictLow => 'Needs work';

  @override
  String get perfVerdictMid => 'Almost there';

  @override
  String get perfVerdictGood => 'Doing well';

  @override
  String get perfVerdictNone => 'Not enough data yet';

  @override
  String get perfFirstRepeat => 'First-time repeat';

  @override
  String get perfTotalRepeat => 'Total repeat';

  @override
  String get perfAvgSession => 'Average session';

  @override
  String get perfOnlineTime => 'Average online time';

  @override
  String get perfMissed => 'Missed requests';

  @override
  String get perfFirstRepeatAbout =>
      'Of the customers who consulted you for the first time in this period, the share who came back for another session.\n\nExample: 10 new customers, 4 of them returned — that is 40%.';

  @override
  String get perfTotalRepeatAbout =>
      'Of everyone you consulted in this period, new or not, the share who have consulted you more than once.\n\nExample: 20 customers, 9 of them have been with you before or came back — that is 45%.';

  @override
  String get perfAvgSessionAbout =>
      'Total billed time in this period divided by the number of sessions. Longer sessions usually mean the customer felt heard.\n\nExample: 120 minutes across 10 sessions — 12 minutes each.';

  @override
  String get perfOnlineTimeAbout =>
      'How long you were reachable each day on average — online or in a session. Breaks and time offline are not counted. We recommend at least six hours a day: customers return to astrologers they can find.';

  @override
  String get perfMissedAbout =>
      'Requests that timed out before you answered, plus the ones you declined. Requests the customer cancelled are not counted. If you need to step away, take a break instead of leaving requests to ring out.';

  @override
  String get perfHowCalculated => 'How it\'s calculated';

  @override
  String get perfShowLess => 'Show less';

  @override
  String get perfNoChange => 'Same as the period before';

  @override
  String perfDeltaUp(String amount) {
    return 'Up $amount on the period before';
  }

  @override
  String perfDeltaDown(String amount) {
    return 'Down $amount on the period before';
  }

  @override
  String get perfOnlineChart => 'Hours online, day by day';

  @override
  String perfGoalLine(int hours) {
    return '${hours}h goal';
  }

  @override
  String perfMissedUnanswered(int count) {
    return 'Timed out · $count';
  }

  @override
  String perfMissedDeclined(int count) {
    return 'Declined · $count';
  }

  @override
  String get perfRatings => 'Ratings';

  @override
  String get perfRatingsAbout =>
      'Lifetime average of published ratings from customers you\'ve consulted.';

  @override
  String get perfRatingOverall => 'Overall';

  @override
  String perfRatingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ratings',
      one: '1 rating',
    );
    return '$_temp0';
  }

  @override
  String get perfNoRatings => 'No ratings yet';

  @override
  String get perfTipOnline =>
      'More hours online is your quickest win — customers can only return to someone they can find.';

  @override
  String get perfTipSession =>
      'Aim for longer sessions: ask a follow-up question before you wrap up.';

  @override
  String get perfTipFirstRepeat =>
      'Give first-time customers a reason to return — tell them what to look at next time.';

  @override
  String get perfTipTotalRepeat =>
      'Your regulars are slipping away. See who\'s gone quiet and be online when they usually come.';

  @override
  String get perfTipMissed =>
      'Too many requests are getting away. Answer before they time out, or take a break when you step away.';

  @override
  String get winBackTitle => 'Win back';

  @override
  String winBackSubtitle(int days) {
    return 'Returning customers you haven\'t spoken to in $days+ days. Open a thread to see where you left off.';
  }

  @override
  String winBackTile(int sessions, int minutes) {
    return '$sessions sessions · $minutes min together';
  }

  @override
  String winBackLast(String time) {
    return 'Last session $time';
  }

  @override
  String get winBackCustomer => 'Customer';

  @override
  String get winBackEmptyTitle => 'No one\'s gone quiet';

  @override
  String get winBackEmptyBody =>
      'Returning customers who stop coming back will show up here.';

  @override
  String get dashActionWaitlist => 'Waitlist';

  @override
  String get dashActionCalls => 'Call history';

  @override
  String get dashActionRemedies => 'Remedies';

  @override
  String get dashActionSounds => 'Sounds';

  @override
  String get waitlistTitle => 'Waitlist';

  @override
  String get waitlistSubtitle =>
      'Customers waiting for you, longest first. When a session ends the next person is told it\'s their turn — or call someone in yourself.';

  @override
  String get waitlistEmptyTitle => 'No one is waiting';

  @override
  String get waitlistEmptyBody =>
      'Customers who try to reach you while you\'re in a session can join your waitlist. They\'ll show up here.';

  @override
  String get waitlistInvite => 'Call in';

  @override
  String waitlistInvited(String name) {
    return '$name has been told it\'s their turn';
  }

  @override
  String waitlistInvitedLeft(String time) {
    return 'Invited · $time to join';
  }

  @override
  String waitlistWaiting(String time) {
    return 'Waiting $time';
  }

  @override
  String get waitlistNew => 'New customer';

  @override
  String waitlistRegular(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions with you',
      one: '1 session with you',
    );
    return '$_temp0';
  }

  @override
  String get waitlistRemove => 'Remove from waitlist';

  @override
  String waitlistRemoveTitle(String name) {
    return 'Remove $name?';
  }

  @override
  String get waitlistRemoveBody =>
      'They lose their place in line and are told you can\'t take them right now.';

  @override
  String get callsTitle => 'Call history';

  @override
  String get callsFilterAll => 'All';

  @override
  String get callsFilterCompleted => 'Completed';

  @override
  String get callsFilterMissed => 'Missed';

  @override
  String get callsStatCompleted => 'Completed';

  @override
  String get callsStatTalkTime => 'Talk time';

  @override
  String get callsStatMissed => 'Missed';

  @override
  String get callsEmptyTitle => 'No calls yet';

  @override
  String get callsEmptyBody =>
      'Voice and video calls with your customers will be listed here.';

  @override
  String get callsEmptyFilter => 'Nothing here';

  @override
  String get remediesTitle => 'Remedies';

  @override
  String get remediesSubtitle =>
      'Gemstones, rudraksha, poojas and more from the store that you\'ve suggested to your customers.';

  @override
  String get remediesSuggest => 'Suggest a remedy';

  @override
  String remediesSummary(int sent, int bought) {
    return '$sent suggested · $bought bought';
  }

  @override
  String remediesCommission(String percent) {
    return 'You earn $percent when a customer buys what you suggested.';
  }

  @override
  String get remediesEmptyTitle => 'No remedies suggested yet';

  @override
  String get remediesEmptyBody =>
      'Suggest a product from the store after a reading. The customer gets it in their app, and you earn a commission if they buy.';

  @override
  String get remedyStatusSent => 'Sent';

  @override
  String get remedyStatusViewed => 'Seen';

  @override
  String get remedyStatusPurchased => 'Bought';

  @override
  String get remedyStatusExpired => 'Expired';

  @override
  String remedyFor(String name, String time) {
    return 'For $name · $time';
  }

  @override
  String get remedySuggestTitle => 'Suggest a remedy';

  @override
  String remedySuggestFor(String name) {
    return 'For $name';
  }

  @override
  String get remedyStepCustomer => 'Who is it for?';

  @override
  String get remedyStepProduct => 'Choose the remedy';

  @override
  String get remedyStepNote => 'How should they use it?';

  @override
  String get remedySearchHint => 'Search gemstones, rudraksha, poojas…';

  @override
  String get remedyNoteHint =>
      'For example: wear it on the ring finger on a Saturday morning.';

  @override
  String get remedyNoProducts => 'No products match that search.';

  @override
  String get remedyNoCustomers =>
      'You can suggest remedies to customers you\'ve consulted. None yet.';

  @override
  String get remedySend => 'Send suggestion';

  @override
  String get remedySent => 'Suggestion sent';

  @override
  String get remedyDisclosure =>
      'The customer sees this as your recommendation and decides for themselves. Suggest only what the chart calls for.';

  @override
  String get toolsTitle => 'All tools';

  @override
  String get toolsGroupWork => 'Your work';

  @override
  String get toolsGroupCustomers => 'Your customers';

  @override
  String get toolsGroupGrow => 'Grow';

  @override
  String get toolsGroupSchedule => 'Schedule & money';

  @override
  String get toolsGroupHelp => 'Updates & help';

  @override
  String get wsCantOpen => 'Couldn\'t open that on this phone';

  @override
  String get wsRemove => 'Remove';

  @override
  String get wsNew => 'NEW';

  @override
  String get wsReadMore => 'Read more';

  @override
  String get wsAnnouncements => 'Announcements';

  @override
  String get wsAnnouncementsEmpty => 'Nothing new right now';

  @override
  String get wsAnnouncementsEmptyBody =>
      'Policy changes, festival timings and new features from TalkAcharya will show up here.';

  @override
  String get wsTraining => 'Training';

  @override
  String get wsTrainingEmpty => 'No videos yet';

  @override
  String get wsTrainingEmptyBody =>
      'Training videos will appear here as they are added.';

  @override
  String get wsFavourites => 'Favourites';

  @override
  String get wsFavouritesSubtitle =>
      'Customers you\'ve marked, with notes only you can see.';

  @override
  String get wsFavouritesEmpty => 'No favourites yet';

  @override
  String get wsFavouritesEmptyBody =>
      'Open a customer\'s chat and choose \"Add to favourites\" from the menu.';

  @override
  String get wsAddFavourite => 'Add to favourites';

  @override
  String wsFavouriteAdded(String name) {
    return '$name added to favourites';
  }

  @override
  String get wsUnfavourite => 'Remove from favourites';

  @override
  String get wsEditNote => 'Edit note';

  @override
  String wsNoteTitle(String name) {
    return 'Note about $name';
  }

  @override
  String get wsNoteHint =>
      'Only you see this. For example: career question, follow up after Diwali.';

  @override
  String get wsCommunity => 'My community';

  @override
  String get wsCommunitySubtitle =>
      'People who follow you. They\'re told when you come online or go live.';

  @override
  String get wsFollowers => 'Followers';

  @override
  String get wsNewThisWeek => 'New this week';

  @override
  String wsFollowingSince(String time) {
    return 'Joined $time';
  }

  @override
  String get wsCommunityEmpty => 'No followers yet';

  @override
  String get wsCommunityEmptyBody =>
      'Customers can follow you from your profile or after a session. Going live is the quickest way to be found.';

  @override
  String get wsReferral => 'Refer & earn';

  @override
  String wsReferralPitch(String reward, String gift) {
    return 'Earn $reward for every new customer who joins with your code. They get $gift.';
  }

  @override
  String get wsCodeCopied => 'Code copied';

  @override
  String get wsShareInvite => 'Share invite';

  @override
  String wsReferralShare(String code, String gift, String link) {
    return 'Consult me on TalkAcharya. Use my code $code when you sign up and get $gift in your wallet. $link';
  }

  @override
  String get wsReferralJoined => 'Joined with your code';

  @override
  String get wsReferralEarned => 'Earned';

  @override
  String get wsReferralHow =>
      'The reward is added to your payouts once the person you invited completes their first paid consultation.';

  @override
  String get wsReferralPending => 'Joined';

  @override
  String get wsReferralRewarded => 'Rewarded';

  @override
  String get wsReferralVoid => 'Not counted';

  @override
  String get wsGallery => 'Photos';

  @override
  String get wsGallerySubtitle => 'Pictures customers see on your profile.';

  @override
  String wsGalleryCount(int count, int max) {
    return '$count of $max photos';
  }

  @override
  String get wsAddPhoto => 'Add photo';

  @override
  String get wsPhotoRemoveTitle => 'Remove this photo?';

  @override
  String get wsGalleryRules =>
      'Use your own photos: you at work, your certificates, poojas you\'ve performed. No phone numbers or other contact details in the picture.';

  @override
  String get wsFeedback => 'Support';

  @override
  String get wsFeedbackSubtitle =>
      'Write to our team — a rate change, a problem, an idea. We read every message and reply here.';

  @override
  String get wsFeedbackBug => 'Something\'s broken';

  @override
  String get wsFeedbackSuggestion => 'Suggestion';

  @override
  String get wsFeedbackPayments => 'Payments';

  @override
  String get wsFeedbackCustomers => 'Customers';

  @override
  String get wsFeedbackOther => 'Other';

  @override
  String get wsFeedbackHint => 'What happened, and what did you expect?';

  @override
  String get wsFeedbackSend => 'Send feedback';

  @override
  String get wsFeedbackTooShort => 'Please write a little more so we can help.';

  @override
  String get wsFeedbackSent => 'Thank you — sent';

  @override
  String get wsFeedbackEarlier => 'What you\'ve sent';

  @override
  String get wsFeedbackReply => 'TalkAcharya replied';

  @override
  String get wsReplies => 'Quick replies';

  @override
  String get wsRepliesSubtitle =>
      'Messages you send often, one tap away in every chat. The ones you use most rise to the top.';

  @override
  String get wsRepliesEmpty => 'No quick replies yet';

  @override
  String get wsReplyNew => 'New quick reply';

  @override
  String get wsReplyHint =>
      'Namaste! Please share your date, time and place of birth.';

  @override
  String wsReplyUsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Used $count times',
      one: 'Used once',
    );
    return '$_temp0';
  }

  @override
  String get wsCalendar => 'Calendar';

  @override
  String get wsCalendarSubtitle =>
      'Your working hours and scheduled lives for the next two weeks.';

  @override
  String get wsCalendarWorking => 'Working hours';

  @override
  String wsCalendarLiveAt(String time) {
    return 'Live stream at $time';
  }

  @override
  String get wsCalendarDayOff => 'Day off';

  @override
  String get wsCalendarDayOffBody => 'No working hours set for this day.';

  @override
  String get wsCalendarNoHours => 'No fixed hours';

  @override
  String get wsCalendarNoHoursBody =>
      'You haven\'t set working hours, so customers can reach you whenever you\'re online.';

  @override
  String get wsCalendarEdit => 'Edit working hours';

  @override
  String get wsCalendarNote =>
      'Outside your working hours you show as away, even with the app open.';

  @override
  String get wsHelpline => 'Helpline';

  @override
  String get wsHelpWhatsapp => 'WhatsApp us';

  @override
  String get wsHelpEmail => 'Email us';

  @override
  String get wsHelpCentre => 'Help centre';

  @override
  String get wsHelpCentreSub => 'Answers to common questions';

  @override
  String get wsHelpNone =>
      'Support contact details aren\'t available right now.';

  @override
  String get wsPhotoPending => 'In review';

  @override
  String get wsPhotoRejected => 'Not approved\nTap for why';

  @override
  String get wsGalleryReviewed =>
      'New photos are reviewed before customers see them. This usually takes a day.';

  @override
  String get ccTool => 'Kundli';

  @override
  String get ccTitle => 'Kundli';

  @override
  String get ccSubtitle =>
      'Charts you cast yourself — a walk-in, a phone client, family. Only you see them.';

  @override
  String get ccNew => 'New chart';

  @override
  String get ccEmpty => 'No charts yet';

  @override
  String get ccEmptyBody =>
      'Add someone\'s birth details to see their full kundali: charts, dasha, yogas, doshas and more.';

  @override
  String ccMoonSign(String sign) {
    return 'Moon in $sign';
  }

  @override
  String ccDeleteTitle(String name) {
    return 'Remove $name?';
  }

  @override
  String get ccDeleteBody =>
      'Their chart is removed from your list. Matches you ran with it go too.';

  @override
  String get ccName => 'Name';

  @override
  String get ccMale => 'Male';

  @override
  String get ccFemale => 'Female';

  @override
  String get ccOther => 'Other';

  @override
  String get ccBirthDate => 'Date of birth';

  @override
  String get ccBirthTime => 'Time of birth';

  @override
  String get ccTimeUnknown => 'Time of birth not known';

  @override
  String get ccTimeUnknownHint =>
      'The lagna and houses can\'t be trusted without it; planets and the Moon sign still can.';

  @override
  String get ccBirthPlace => 'Place of birth';

  @override
  String get ccSave => 'Cast chart';

  @override
  String get mmTitle => 'Matchmaking';

  @override
  String get mmSubtitle => 'Guna Milan between two of your saved charts.';

  @override
  String get mmBoy => 'Boy';

  @override
  String get mmGirl => 'Girl';

  @override
  String get mmRun => 'Match kundlis';

  @override
  String get mmRecent => 'Recent matches';

  @override
  String get mmNeedTwo => 'Add two charts first';

  @override
  String get mmNeedTwoBody =>
      'Matchmaking compares two saved charts. Add the boy\'s and the girl\'s birth details to begin.';

  @override
  String get remediesTabStore => 'From the store';

  @override
  String get remediesTabFree => 'Free advice';

  @override
  String get adviceTitle => 'Advise a free remedy';

  @override
  String get adviceSubtitle =>
      'A mantra, a fast, a charity — something that costs them nothing to follow.';

  @override
  String get adviceListSubtitle =>
      'Remedies you\'ve advised that cost nothing to follow. Each one went to the customer in their chat.';

  @override
  String get adviceEmptyTitle => 'No free advice yet';

  @override
  String get adviceEmptyBody =>
      'Advise a mantra, a fast or a charity after a reading. It reaches the customer as a message they can keep.';

  @override
  String get adviceStepLibrary => 'Pick from the library';

  @override
  String get adviceStepWrite => 'Or write your own';

  @override
  String get adviceLibraryEmpty =>
      'Nothing in the library for this yet — write your own below.';

  @override
  String get adviceFieldTitle => 'Remedy';

  @override
  String get adviceFieldBody => 'How to do it';

  @override
  String get adviceHowSent =>
      'This is sent to the customer as a message in your chat, so the chat has to be open: during a session, or in the follow-up window after it.';

  @override
  String get adviceSend => 'Send advice';

  @override
  String get adviceSent => 'Advice sent';

  @override
  String get adviceCatMantra => 'Mantra';

  @override
  String get adviceCatStotra => 'Stotra';

  @override
  String get adviceCatDaan => 'Daan';

  @override
  String get adviceCatVrat => 'Vrat';

  @override
  String get adviceCatPuja => 'Puja';

  @override
  String get adviceCatLifestyle => 'Lifestyle';

  @override
  String get poojaTool => 'Mandir puja';

  @override
  String get poojaBookingsTool => 'My bookings';

  @override
  String get poojaCalendarTitle => 'Mandir puja';

  @override
  String get poojaCalendarSubtitle =>
      'Poojas open for booking, soonest first. Suggest one to a customer — you earn a commission when they book.';

  @override
  String get poojaCalendarEmpty => 'No poojas scheduled';

  @override
  String get poojaCalendarEmptyBody =>
      'When partner temples open dates for booking, they\'ll appear here.';

  @override
  String poojaFrom(String price) {
    return 'From $price';
  }

  @override
  String poojaSeatsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places left',
      one: '1 place left',
    );
    return '$_temp0';
  }

  @override
  String get poojaSuggest => 'Suggest to a customer';

  @override
  String get poojaBookingsTitle => 'My bookings';

  @override
  String get poojaBookingsSubtitle =>
      'Poojas your customers booked on your suggestion, and where each one stands.';

  @override
  String get poojaBookingsEmpty => 'No bookings yet';

  @override
  String get poojaBookingsEmptyBody =>
      'When a customer books a pooja you suggested, it shows up here.';

  @override
  String get poojaStatusPending => 'Payment pending';

  @override
  String get poojaStatusConfirmed => 'Booked';

  @override
  String get poojaStatusPerformed => 'Performed';

  @override
  String get poojaStatusDone => 'Video shared';

  @override
  String get poojaStatusCancelled => 'Cancelled';

  @override
  String get poojaNextDate => 'Next available date';

  @override
  String get offerTitle => 'Offers';

  @override
  String get offerSubtitle =>
      'Put a discount on your rates for a while to bring customers in.';

  @override
  String get offerPickPercent => 'Discount';

  @override
  String get offerPickDuration => 'Runs for';

  @override
  String get offerPickAudience => 'Who gets it';

  @override
  String get offerPickChannels => 'On which sessions';

  @override
  String get offerChannelsHint => 'Pick none to cover chat, voice and video.';

  @override
  String offerPercentOff(int percent) {
    return '$percent% off';
  }

  @override
  String offerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours',
      one: '1 hour',
    );
    return '$_temp0';
  }

  @override
  String offerDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get offerAudienceAll => 'Everyone';

  @override
  String get offerAudienceNew => 'New customers';

  @override
  String get offerAllChannels => 'All sessions';

  @override
  String get offerChannelChat => 'Chat';

  @override
  String get offerChannelVoice => 'Voice';

  @override
  String get offerChannelVideo => 'Video';

  @override
  String get offerWhoPays =>
      'The discount comes out of your rate: while the offer runs, sessions are billed at the lower price and your earnings follow it. Customers see the offer on your profile.';

  @override
  String get offerStart => 'Start offer';

  @override
  String get offerStarted => 'Your offer is live';

  @override
  String get offerLiveBadge => 'LIVE NOW';

  @override
  String offerEndsAt(String when) {
    return 'Ends $when';
  }

  @override
  String get offerSessions => 'Sessions';

  @override
  String get offerEarned => 'Earned';

  @override
  String offerSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions',
      one: '1 session',
    );
    return '$_temp0';
  }

  @override
  String get offerEnd => 'End offer';

  @override
  String get offerEndTitle => 'End this offer now?';

  @override
  String get offerEndBody =>
      'New sessions go back to your normal rates. Sessions already booked keep the offer price.';

  @override
  String get offerEarlier => 'Earlier offers';

  @override
  String get offerOffTitle => 'Offers are paused';

  @override
  String get offerOffBody =>
      'Offers are switched off for now. Check back later.';

  @override
  String get perfPromoTitle => 'Welcome-offer customers';

  @override
  String get perfPromoBody =>
      'New customers on the platform\'s welcome offer. You are paid your full rate for these sessions.';

  @override
  String get perfPromoSessions => 'Sessions';

  @override
  String get perfPromoRating => 'Their rating';

  @override
  String perfPromoRepeat(int returned, int customers) {
    return 'Came back ($returned of $customers)';
  }

  @override
  String get callSetupTitle => 'Ring on a locked phone';

  @override
  String get callSetupSubtitle =>
      'Make sure consultation calls ring this phone even with the screen off.';

  @override
  String get callSetupMenuSub =>
      'Check that calls reach you with the screen off';

  @override
  String get callSetupReady =>
      'This phone is set to ring for consultations, even locked.';

  @override
  String get callSetupNotReady =>
      'Calls may not ring this phone with the screen off. Fix the items below.';

  @override
  String get callSetupNotAndroid => 'Nothing to set up on this phone.';

  @override
  String get callSetupNotifications => 'Notifications';

  @override
  String get callSetupNotificationsHelp =>
      'Allow notifications for TalkAcharya.';

  @override
  String get callSetupCallChannel => 'Call ringing';

  @override
  String get callSetupCallChannelHelp =>
      'The \"Incoming consultations\" category must stay on, with sound.';

  @override
  String get callSetupFullScreen => 'Show calls over the lock screen';

  @override
  String get callSetupFullScreenHelp =>
      'Lets a call fill the screen and wake the phone, like a phone call.';

  @override
  String get callSetupBattery => 'Battery optimisation';

  @override
  String get callSetupBatteryHelp =>
      'Set TalkAcharya to \"Don\'t optimise\" / \"Unrestricted\" so a call can wake the app.';

  @override
  String get callSetupAutostart => 'Autostart (phone maker\'s setting)';

  @override
  String get callSetupAutostartHelp =>
      'Your phone has its own switch that stops apps waking up. Turn it on for TalkAcharya.';

  @override
  String get callSetupLockScreen => 'Show on lock screen (Xiaomi)';

  @override
  String get callSetupLockScreenHelp =>
      'Under Other permissions, allow \"Show on lock screen\" and \"Display pop-up windows\".';

  @override
  String get callSetupFix => 'Fix';

  @override
  String get callSetupCheck => 'Check';

  @override
  String get callSetupTestTitle => 'Test it';

  @override
  String get callSetupTestBody =>
      'Tap the button, lock the phone and wait — it should ring like a call within about 10 seconds.';

  @override
  String get callSetupTestButton => 'Send me a test call';

  @override
  String callSetupTestSent(int seconds) {
    return 'Test call coming in $seconds seconds — lock your phone now.';
  }

  @override
  String get callSetupTestNoPhone =>
      'This phone is not registered for calls yet. Open the app once with internet on, then try again.';

  @override
  String get callSetupTestWorked =>
      'The test call reached you. Calls will ring this phone.';

  @override
  String get callSetupHomeTitle =>
      'Calls may not ring when your phone is locked';

  @override
  String get callSetupHomeBody => 'Tap to fix a phone setting.';

  @override
  String get authSessionReplaced =>
      'You were signed out because your account was signed in on another phone.';

  @override
  String get appUpdateAvailable => 'A new version of the app is available.';

  @override
  String get appUpdateAction => 'Update';

  @override
  String get appUpdateReady => 'The update is downloaded. Restart to finish.';

  @override
  String get appUpdateRestart => 'Restart';

  @override
  String get nextOnlineSet => 'Set next online';

  @override
  String nextOnlineBack(String when) {
    return 'Back $when · Change';
  }

  @override
  String nextOnlineSheetTitle(String channel) {
    return 'When will you take $channel again?';
  }

  @override
  String nextOnlineInfo(String channel) {
    return '$channel stays off until then and comes back on by itself. Customers see when you will be back.';
  }

  @override
  String get nextOnlineDay => 'Day';

  @override
  String get nextOnlineTime => 'Time';

  @override
  String get nextOnlineToday => 'Today';

  @override
  String get nextOnlineTomorrow => 'Tomorrow';

  @override
  String nextOnlineWhen(String day, String time) {
    return '$day, $time';
  }

  @override
  String get nextOnlinePickDate => 'Pick a date';

  @override
  String get nextOnlineCustomTime => 'Other time';

  @override
  String get nextOnlineConfirm => 'Set next online';

  @override
  String nextOnlineConfirmAt(String when) {
    return 'Back $when';
  }

  @override
  String nextOnlineTurnOn(String channel) {
    return 'Turn $channel on now';
  }

  @override
  String get nextOnlinePast => 'Pick a time that is still ahead';

  @override
  String nextOnlineDone(String channel, String when) {
    return '$channel is off until $when';
  }

  @override
  String nextOnlineCleared(String channel) {
    return '$channel is on again';
  }

  @override
  String incomingCallKind(String channel) {
    return 'Incoming $channel request';
  }

  @override
  String get incomingCallCustomer => 'Customer';

  @override
  String get incomingCallHint => 'A customer is waiting for you';

  @override
  String get incomingCallTest => 'Test call';

  @override
  String get incomingCallTestHint =>
      'This is how a consultation rings your phone';

  @override
  String get incomingCallAccept => 'Accept';

  @override
  String get incomingCallDecline => 'Decline';

  @override
  String get pubTitle => 'Public profile';

  @override
  String get pubMenuSub => 'See your profile the way customers do';

  @override
  String get pubNote => 'This is how customers see your profile.';

  @override
  String get pubHidden => 'Your profile is hidden from customers right now.';

  @override
  String get pubEdit => 'Edit';

  @override
  String get pubOnline => 'Online now';

  @override
  String get pubOffline => 'Offline';

  @override
  String get pubPhotos => 'Photos';

  @override
  String pubPhotosWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more are waiting for review',
      one: '1 more is waiting for review',
    );
    return '$_temp0';
  }

  @override
  String pubPhotosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos',
      one: '1 photo',
    );
    return '$_temp0';
  }

  @override
  String pubPhotoOf(int index, int total) {
    return '$index of $total';
  }

  @override
  String get pubPhotosEmpty =>
      'No photos on your profile yet. Customers trust a profile they can see.';

  @override
  String get pubAddPhotos => 'Add photos';

  @override
  String get pubManage => 'Manage photos';

  @override
  String get pubSeeAll => 'See all';

  @override
  String pubPerMinute(String price) {
    return '$price/min';
  }

  @override
  String get pubRatesEmpty => 'No rates set yet.';

  @override
  String get pubExpertise => 'Expertise';

  @override
  String get pubLanguages => 'Languages';

  @override
  String get pubNothingYet => 'Nothing added yet.';

  @override
  String get pubAbout => 'About';

  @override
  String get pubAboutEmpty =>
      'Write a few lines about yourself, so customers know who they are talking to.';

  @override
  String get pubReadMore => 'Read more';

  @override
  String get pubReadLess => 'Show less';

  @override
  String get pubReviews => 'What clients say';

  @override
  String get pubReviewsEmpty =>
      'Your well-rated, written reviews will show here.';

  @override
  String get kycAadhaar => 'Aadhaar card';

  @override
  String get kycBankProof => 'Bank proof';

  @override
  String get kycOtherDocument => 'A required document';

  @override
  String get kycAadhaarInvalid => 'Aadhaar has 12 digits';

  @override
  String get kycNumberNeeded => 'Enter the document number first';

  @override
  String get kycDocVerified => 'Verified';

  @override
  String get kycDocSentBack => 'Sent back: please upload it again';

  @override
  String get kycDocNeeded => 'Needed';

  @override
  String get kycDocOptional => 'Optional';

  @override
  String get kycDocWaiting => 'Waiting for review';

  @override
  String kycDocEndsIn(String digits) {
    return 'ends in $digits';
  }

  @override
  String get kycDocReplace => 'Replace';

  @override
  String kycDocNumber(String document) {
    return '$document number';
  }

  @override
  String kycDocNumberKeep(String digits) {
    return 'Leave empty to keep the one ending in $digits';
  }

  @override
  String get kycDocAddPhoto => 'Add a photo of it';

  @override
  String get kycDocReplacePhoto => 'Upload a new photo';

  @override
  String get wizDocsRequired => 'Add every document marked as needed';

  @override
  String get obStageDocuments => 'Documents being checked';

  @override
  String get obStageInterview => 'Interview';

  @override
  String get obStageDecision => 'Final decision';

  @override
  String get obFixTitle => 'Something needs your attention';

  @override
  String get obFixBody =>
      'Our reviewer sent the items below back. Correct them and your application moves on.';

  @override
  String get obBankFixTitle => 'Your bank details need a correction';

  @override
  String get obBankFix => 'Correct bank details';

  @override
  String get obInterviewTitle => 'Your interview';

  @override
  String obInterviewWhen(String when) {
    return '$when';
  }

  @override
  String get obInterviewPhone => 'We will call you on your registered number.';

  @override
  String get obInterviewWhatsapp =>
      'We will call you on WhatsApp on your registered number.';

  @override
  String get obInterviewLink =>
      'Join with the meeting link below at that time.';

  @override
  String get obInterviewJoin => 'Open meeting link';

  @override
  String get obInterviewWaiting =>
      'Your documents are in order. We will set a time for your interview and tell you.';

  @override
  String get obInterviewMissed =>
      'We missed you at your interview. We will set a new time and tell you.';

  @override
  String obInterviewToday(String time) {
    return 'Today, $time';
  }

  @override
  String obInterviewTomorrow(String time) {
    return 'Tomorrow, $time';
  }

  @override
  String obInterviewOn(String date, String time) {
    return '$date, $time';
  }

  @override
  String get reportsTitle => 'Session reports';

  @override
  String get reportsMenuSub => 'What customers reported, and your side of it';

  @override
  String get reportsSubtitle =>
      'When a customer reports a session, you see it here and can give your side before our team decides.';

  @override
  String get reportsDetailTitle => 'Report';

  @override
  String get reportsEmptyTitle => 'No reports';

  @override
  String get reportsEmptyBody =>
      'No customer has reported any of your sessions.';

  @override
  String get reportsACustomer => 'A customer';

  @override
  String get reportsReplyNeeded => 'Your reply is needed';

  @override
  String get reportsUnderReview => 'Under review';

  @override
  String get reportsCleared => 'No action taken';

  @override
  String get reportsDecided => 'Decided';

  @override
  String reportsWaitingTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reports need your reply',
      one: '1 report needs your reply',
    );
    return '$_temp0';
  }

  @override
  String get reportsWaitingBody =>
      'Our team decides after hearing from you, or when the time runs out.';

  @override
  String reportsReplyBy(String when) {
    return 'Reply by $when';
  }

  @override
  String get reportsTypeBilling => 'About the charge';

  @override
  String get reportsTypeConduct => 'About conduct';

  @override
  String get reportsTypeQuality => 'About the quality of the session';

  @override
  String get reportsTypeNoShow => 'Did not get the session';

  @override
  String get reportsTypeTechnical => 'A technical problem';

  @override
  String get reportsTypeOther => 'A report';

  @override
  String get reportsHeroReplyBody =>
      'Tell us what happened in this session. Our team reads both sides before deciding.';

  @override
  String reportsHeroReplyBy(String when) {
    return 'Tell us what happened in this session by $when. Our team reads both sides before deciding.';
  }

  @override
  String get reportsHeroReviewBody =>
      'Our team is looking into it. You will be told as soon as it is decided.';

  @override
  String get reportsHeroClearedBody =>
      'Our team looked into it and took no action against you.';

  @override
  String get reportsHeroDecidedBody =>
      'Our team has decided this report. The outcome is below.';

  @override
  String reportsSaidTitle(String name) {
    return 'What $name said';
  }

  @override
  String get reportsFactSession => 'Session';

  @override
  String get reportsFactLength => 'Length';

  @override
  String get reportsFactBilled => 'Billed';

  @override
  String reportsMinutes(int count) {
    return '$count min';
  }

  @override
  String get reportsMySideTitle => 'Your side';

  @override
  String get reportsMySideHint => 'Say what happened, in your own words.';

  @override
  String get reportsReplyHint =>
      'For example: how long the session ran, what you covered, what went wrong and why.';

  @override
  String get reportsReplyNote =>
      'This goes to our review team, not to the customer. You can reply once, so say everything you want considered.';

  @override
  String get reportsReplySend => 'Send my reply';

  @override
  String get reportsReplyTooShort =>
      'Write at least a sentence about what happened';

  @override
  String get reportsReplySent => 'Your reply has been sent to our team';

  @override
  String reportsSentAt(String when) {
    return 'Sent $when';
  }

  @override
  String get reportsNoReply => 'No reply was given before this was decided.';

  @override
  String get reportsOutcomeTitle => 'What was decided';

  @override
  String get reportsOutcomeNone => 'No action was taken against you.';

  @override
  String get reportsOutcomeRefund =>
      'The customer was refunded. Your earning for this session is unchanged.';

  @override
  String reportsOutcomePenalty(String amount) {
    return 'The customer was refunded, and $amount was deducted from your earnings.';
  }

  @override
  String get reportsOutcomeNote => 'Note from our team';

  @override
  String get delAccTitle => 'Delete account';

  @override
  String get delAccHeroTitle => 'Delete your account';

  @override
  String get delAccStepNow => 'You are signed out on every phone right away.';

  @override
  String delAccStepWait(int days) {
    return 'Your account is erased after $days days.';
  }

  @override
  String delAccStepCancel(int days) {
    return 'Changed your mind? Sign in again within $days days and the deletion is cancelled.';
  }

  @override
  String get delAccRemovedTitle => 'What is removed';

  @override
  String get delAccRemoved1 =>
      'Your name, phone number, photo and other profile details';

  @override
  String get delAccRemoved3 => 'Your devices and notifications';

  @override
  String get delAccKeptTitle => 'What we keep';

  @override
  String get delAccKept1 =>
      'Payment, wallet and invoice records, for as long as the law requires — without your name';

  @override
  String get delAccKept2 =>
      'Past consultations, chats and reviews: the other person keeps their copy, yours shows as from a deleted user';

  @override
  String get delAccInSession =>
      'You have a consultation in progress. Finish or cancel it first.';

  @override
  String get delAccReasonTitle => 'Why are you leaving?';

  @override
  String get delAccReasonHint => 'Optional. It helps us do better.';

  @override
  String delAccUnderstand(int days) {
    return 'I understand this cannot be undone after $days days';
  }

  @override
  String get delAccButton => 'Delete my account';

  @override
  String get delAccSheetTitle => 'Delete your account?';

  @override
  String get delAccSheetBody =>
      'You will be signed out on every phone right now.';

  @override
  String get delAccKeep => 'Keep my account';

  @override
  String get delAccDone => 'Your account is scheduled for deletion';

  @override
  String get delAccMenu => 'Delete account';

  @override
  String get delAccMenuSub => 'Erase your account and your data';

  @override
  String get delAccRemovedAstro =>
      'Your profile text and photos, identity documents and bank details';

  @override
  String get delAccPayoutNote =>
      'Wait for any pending payout before you delete. Once your bank details are erased we cannot pay it.';

  @override
  String get primerAllow => 'Allow all';

  @override
  String get primerLater => 'Not now';

  @override
  String get primerDone => 'Continue';

  @override
  String get primerOpenSettings => 'Open settings';

  @override
  String get primerAllowed => 'Allowed';

  @override
  String get primerNotifications => 'Notifications';

  @override
  String get primerMicrophone => 'Microphone';

  @override
  String get primerCamera => 'Camera';

  @override
  String get primerTitle => 'Be ready for your first call';

  @override
  String get primerBody =>
      'Allow these once now, so a customer\'s call is never held up by a permission prompt.';

  @override
  String get primerNotificationsWhy =>
      'So a consultation request rings your phone, even when it is locked';

  @override
  String get primerMicrophoneWhy => 'For voice and video consultations';

  @override
  String get primerCameraWhy => 'For video consultations and going live';

  @override
  String get primerBlockedNote =>
      'Something was not allowed. You can turn it on in your phone\'s settings; without it, calls of that kind will not work.';

  @override
  String get authJoinTitle => 'New here? Join as an astrologer';

  @override
  String get authJoinBody =>
      'There is no separate sign-up. Enter your mobile number above and your application starts.';

  @override
  String get authJoinStep1 => 'Verify your mobile number';

  @override
  String get authJoinStep2 =>
      'Fill in your profile: skills, languages, experience';

  @override
  String get authJoinStep3 => 'Upload your documents and bank details';

  @override
  String get authJoinStep4 =>
      'A short interview with our team, then you are approved';

  @override
  String get trainSubtitle =>
      'Short lessons on working with TalkAcharya. They play right here.';

  @override
  String get trainRequiredShelf => 'Required';

  @override
  String get trainMoreShelf => 'More lessons';

  @override
  String get trainHeroDone => 'Training complete';

  @override
  String trainHeroCount(int done, int total) {
    return '$done of $total required lessons done';
  }

  @override
  String get trainHeroDoneBody =>
      'You have finished every required lesson. Come back to any of them whenever you like.';

  @override
  String get trainHeroBlockedBody =>
      'Finish the required lessons to start using the app.';

  @override
  String get trainHeroRequiredBody =>
      'These lessons are required for every astrologer.';

  @override
  String get trainHeroOptionalBody =>
      'Recommended before you take your first consultation.';

  @override
  String get trainLanguage => 'Lesson language';

  @override
  String get trainDone => 'Done';

  @override
  String get trainQuizLeft => 'Quiz left';

  @override
  String trainPercent(int percent) {
    return '$percent% watched';
  }

  @override
  String get trainRequiredTag => 'Required';

  @override
  String get trainEnterApp => 'Enter the app';

  @override
  String get trainNoVideo => 'This lesson has no video yet.';

  @override
  String get trainCantPlay =>
      'The video could not be played. Check your connection and try again.';

  @override
  String get trainLessonDone => 'Lesson complete';

  @override
  String get trainAbout => 'About this lesson';

  @override
  String get trainStateDone => 'Lesson complete';

  @override
  String get trainStateDoneBody =>
      'You can watch it again any time, and skip to any part.';

  @override
  String get trainStateQuiz => 'Now the quiz';

  @override
  String get trainStateQuizBody =>
      'You have watched the lesson. Answer a few questions to finish it.';

  @override
  String trainStateWatching(int percent) {
    return '$percent% watched';
  }

  @override
  String trainStateWatchingBody(int needed) {
    return 'Watch $needed% of the lesson for it to count. You can go back, but not skip ahead.';
  }

  @override
  String get trainTakeQuiz => 'Take the quiz';

  @override
  String get trainQuizTitle => 'Quiz';

  @override
  String get trainQuizSubmit => 'Submit answers';

  @override
  String trainQuizQuestion(int number) {
    return 'Question $number';
  }

  @override
  String get trainQuizPassed => 'Passed';

  @override
  String trainQuizPassedBody(int score) {
    return 'You scored $score%. This lesson is complete.';
  }

  @override
  String get trainQuizFailed => 'Not quite';

  @override
  String trainQuizFailedBody(int score, int pass) {
    return 'You scored $score%. You need $pass% to pass. Have another go.';
  }

  @override
  String get trainQuizContinue => 'Continue';

  @override
  String get trainQuizRetry => 'Try again';

  @override
  String get trainGateTitle => 'Complete your training';

  @override
  String get trainGateBody =>
      'You are approved. Before you start taking consultations, watch the required lessons. It does not take long.';

  @override
  String get trainGateStart => 'Start training';

  @override
  String get trainGateContinue => 'Continue training';

  @override
  String get trainWhileWaiting => 'Watch the training meanwhile';

  @override
  String get trainWhileWaitingBody =>
      'Lessons you finish now are counted once you are approved.';

  @override
  String get ratesSetByPlatformTitle => 'Your rates are set by TalkAcharya';

  @override
  String get ratesSetByPlatformBody =>
      'We set them from your performance — rating, repeat customers, how quickly you answer. Doing well and want a higher rate? Request a change and our team will look at it.';

  @override
  String get ratesRequestChange => 'Request a rate change';

  @override
  String get ratesNotSetYet => 'Not set yet — our team will set it';

  @override
  String get wsFeedbackRates => 'Rate change';

  @override
  String get wsFeedbackRatesHint =>
      'Which rate would you like changed, and why? E.g. your rating, repeat customers, experience.';

  @override
  String get assistantTitle => 'Assistant chats';

  @override
  String get assistantInboxSubtitle =>
      'Free messages customers send from your profile';

  @override
  String assistantWaitingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count customers waiting for your reply',
      one: '1 customer waiting for your reply',
    );
    return '$_temp0';
  }

  @override
  String get assistantInboxEmptyTitle => 'No messages yet';

  @override
  String get assistantInboxEmptyBody =>
      'When a customer messages you from your profile, it shows up here.';

  @override
  String get assistantYouPrefix => 'You: ';

  @override
  String get assistantRoomSubtitleAstro =>
      'Assistant chat · free for the customer';

  @override
  String get assistantHintAstro => 'Write a reply';

  @override
  String get assistantEmptyTitleAstro => 'Nothing here yet';

  @override
  String get assistantEmptyBodyAstro =>
      'This customer\'s messages will show up here.';

  @override
  String get assistantIntroAstro =>
      'A free chat the customer started from your profile. It is not a paid consultation — for a full reading, ask them to start one.';

  @override
  String get assistantWaitForReply =>
      'Waiting for a reply before more messages can be sent.';

  @override
  String get assistantBlocked => 'Messages are turned off in this chat.';

  @override
  String get assistantDisabled => 'Assistant chat is not available right now.';

  @override
  String get assistantNotSent => 'Not sent · Tap for options';

  @override
  String get assistantRetry => 'Try again';

  @override
  String get assistantDiscard => 'Delete message';

  @override
  String get assistantToday => 'Today';

  @override
  String get assistantYesterday => 'Yesterday';

  @override
  String get msTitle => 'My store';

  @override
  String get msSubtitle => 'Your products, services and orders';

  @override
  String get msSubtitleNew => 'Sell your own products and services';

  @override
  String get msEditStore => 'Store details';

  @override
  String get msTabListings => 'Listings';

  @override
  String get msTabOrders => 'Orders';

  @override
  String get msTabBookings => 'Bookings';

  @override
  String get msAddListing => 'Add';

  @override
  String get msUnavailableTitle => 'Selling isn\'t open yet';

  @override
  String get msUnavailableBody =>
      'You\'ll be able to sell your own products and services here soon.';

  @override
  String get msIntroTitle => 'Your own store on TalkAcharya';

  @override
  String get msIntroBody =>
      'Sell what you trust — energised rudraksha, yantras, gemstones — and the poojas and rituals you perform. Customers find them in the store and on your profile.';

  @override
  String get msStep1Title => 'Set up your store';

  @override
  String get msStep1Body =>
      'A name and the address your parcels are picked up from. Our team approves it.';

  @override
  String get msStep2Title => 'List products and services';

  @override
  String get msStep2Body =>
      'Photos from your phone, a description, price and stock. Photos are cropped to fit automatically.';

  @override
  String get msStep3Title => 'Quick review, then live';

  @override
  String get msStep3Body =>
      'We check each listing for promises of results before it goes live.';

  @override
  String get msStep4Title => 'Get paid with your earnings';

  @override
  String get msStep4Body =>
      'Ship orders or perform the booked service; your share joins your payouts.';

  @override
  String get msSetUpStore => 'Set up my store';

  @override
  String get msPendingTitle => 'Waiting for approval';

  @override
  String get msPendingBody =>
      'Our team is checking your store. You can prepare listings meanwhile — they go live once both are approved.';

  @override
  String get msSuspendedTitle => 'Your store is paused';

  @override
  String get msSuspendedBody =>
      'Your listings aren\'t shown to customers. Write to support to know more.';

  @override
  String get msNoListingsTitle => 'Nothing listed yet';

  @override
  String get msNoListingsBody =>
      'Tap Add to list your first product or service.';

  @override
  String get msOrdersAfterApproval =>
      'Orders and bookings appear here once your store is approved.';

  @override
  String get msNoOrdersTitle => 'No orders yet';

  @override
  String get msNoOrdersBody =>
      'When a customer buys something you sell, it shows up here.';

  @override
  String get msNoBookingsTitle => 'No bookings yet';

  @override
  String get msNoBookingsBody =>
      'Services customers book from you show up here.';

  @override
  String get msOrdersToDo => 'To do';

  @override
  String get msOrdersEarlier => 'Earlier';

  @override
  String get msStatusDraft => 'Draft';

  @override
  String get msStatusInReview => 'In review';

  @override
  String get msStatusLive => 'Live';

  @override
  String get msStatusChanges => 'Changes needed';

  @override
  String get msOutOfStock => 'Out of stock';

  @override
  String msStockCount(int count) {
    return '$count in stock';
  }

  @override
  String msSoldCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sold',
      one: '1 sold',
      zero: 'Not sold yet',
    );
    return '$_temp0';
  }

  @override
  String get msTeamSaid => 'Our team said';

  @override
  String get msOrderAwaiting => 'Needs your OK';

  @override
  String get msOrderNew => 'New';

  @override
  String get msOrderPreparing => 'Preparing';

  @override
  String get msOrderShipped => 'Shipped';

  @override
  String get msOrderDelivered => 'Delivered';

  @override
  String get msOrderCompleted => 'Completed';

  @override
  String get msOrderCancelled => 'Cancelled';

  @override
  String get msOrderReturned => 'Returned';

  @override
  String get msBookingToDo => 'To perform';

  @override
  String get msBookingPerformed => 'Performed';

  @override
  String get msBookingProofShared => 'Proof shared';

  @override
  String get msBookingDone => 'Completed';

  @override
  String get msBookingCancelled => 'Cancelled';

  @override
  String msBookingFor(String date) {
    return 'For $date';
  }

  @override
  String get msMarkPerformed => 'Mark performed';

  @override
  String get msShareProof => 'Share photo / video';

  @override
  String get msProofPhoto => 'A photo';

  @override
  String get msProofVideo => 'A video';

  @override
  String get msProofShared => 'Shared with the customer';

  @override
  String get msSetupSubtitle =>
      'Customers see the name; the address is only for pickups.';

  @override
  String get msStoreSection => 'Your store';

  @override
  String get msStoreName => 'Store name';

  @override
  String get msStoreAbout => 'About your store';

  @override
  String get msStoreAboutHint => 'What you sell and why customers can trust it';

  @override
  String get msPickupSection => 'Pickup address';

  @override
  String get msPickupHint =>
      'Where the courier collects parcels. Not shown to customers.';

  @override
  String get msAddressLine1 => 'House / shop, street';

  @override
  String get msAddressLine2 => 'Area, landmark (optional)';

  @override
  String get msCity => 'City';

  @override
  String get msState => 'State';

  @override
  String get msPin => 'PIN code';

  @override
  String get msPinInvalid => 'Enter a 6-digit PIN code';

  @override
  String get msPickupPhone => 'Phone for the courier';

  @override
  String get msSetupNote =>
      'TalkAcharya invoices customers and handles GST, so you don\'t need a GSTIN. Your share is paid with your earnings.';

  @override
  String get msSendForApproval => 'Send for approval';

  @override
  String get msStoreOpened => 'Your store is open';

  @override
  String get msStoreSentForApproval =>
      'Sent — we\'ll let you know once it\'s approved';

  @override
  String get msRequired => 'Required';

  @override
  String get msNewListing => 'New listing';

  @override
  String get msEditListing => 'Edit listing';

  @override
  String get msStopSelling => 'Stop selling';

  @override
  String get msStoppedSelling => 'Taken off sale — it\'s a draft again';

  @override
  String get msDelete => 'Delete';

  @override
  String get msDeleteTitle => 'Delete this listing?';

  @override
  String get msDeleteBody =>
      'It leaves your store. Orders already placed are not affected.';

  @override
  String get msSaveDraft => 'Save draft';

  @override
  String get msSaveChanges => 'Save changes';

  @override
  String get msSendForReview => 'Send for review';

  @override
  String get msSentForReview =>
      'Sent for review — we\'ll tell you when it\'s live';

  @override
  String get msFixChecklist =>
      'Saved. Finish the list above to send it for review.';

  @override
  String get msBackToReview =>
      'Saved. It\'s off sale until our team checks the changes.';

  @override
  String get msLiveEditTitle => 'This will go back to review';

  @override
  String get msLiveEditBody =>
      'You changed what customers read or see. The listing comes off sale until our team checks it again. Price and stock changes don\'t need a review.';

  @override
  String get msLiveEditGo => 'Save and send';

  @override
  String get msPhotos => 'Photos';

  @override
  String msPhotosHint(int count) {
    return 'Up to $count. Any size — they\'re cropped to fit. The first is the cover.';
  }

  @override
  String msPhotoLimit(int count) {
    return 'Up to $count photos per listing';
  }

  @override
  String get msPhotoCamera => 'Take a photo';

  @override
  String get msPhotoGallery => 'Choose from gallery';

  @override
  String get msAddPhoto => 'Add photo';

  @override
  String get msCover => 'Cover';

  @override
  String get msMakeCover => 'Make it the cover';

  @override
  String get msRemovePhoto => 'Remove photo';

  @override
  String get msWhatSection => 'What you\'re selling';

  @override
  String get msType => 'Type';

  @override
  String get msKindProduct => 'Product';

  @override
  String get msKindService => 'Service';

  @override
  String get msCategory => 'Category';

  @override
  String get msTitleField => 'Name';

  @override
  String get msTitleHintProduct => 'e.g. Five Mukhi Rudraksha, Nepal';

  @override
  String get msTitleHintService => 'e.g. Navgraha Shanti Pooja';

  @override
  String get msSubtitleField => 'One line under the name (optional)';

  @override
  String get msDescription => 'Description';

  @override
  String get msDescHintProduct =>
      'What it is, where it comes from, how it\'s prepared or energised';

  @override
  String get msDescHintService =>
      'What you do, where, how long it takes, what the customer receives';

  @override
  String get msSignificance => 'Traditional significance (optional)';

  @override
  String get msHowToUse => 'How to wear / use (optional)';

  @override
  String get msHowPerformed => 'How it\'s performed (optional)';

  @override
  String get msClaimsRule =>
      'Don\'t promise results or cures (\"guaranteed wealth\", \"cures illness\"). Listings that do are sent back.';

  @override
  String get msDetailsSection => 'Details';

  @override
  String get msPriceSection => 'Price and stock';

  @override
  String get msPriceHint =>
      'Customers pay this, taxes included. Changes apply at once.';

  @override
  String get msPrice => 'Price';

  @override
  String get msPriceInvalid => 'Enter a price';

  @override
  String get msMrp => 'MRP (optional)';

  @override
  String get msMrpHint => 'Shown struck through';

  @override
  String get msMrpBelowPrice => 'Can\'t be below the price';

  @override
  String get msStock => 'In stock';

  @override
  String get msStockHint => '0 = out of stock';

  @override
  String get msWeight => 'Packed weight';

  @override
  String get msWeightHint => 'For delivery charges';

  @override
  String get msLeadProduct => 'Ships within';

  @override
  String get msLeadService => 'Performed within';

  @override
  String get msDays => 'days';

  @override
  String get msDraftExplain =>
      'Only you can see this. Send it for review when it\'s ready.';

  @override
  String get msReviewExplain =>
      'Our team is checking it. You\'ll get a notification when it\'s live.';

  @override
  String get msLiveExplain =>
      'Customers can buy this now. Price and stock changes apply at once.';

  @override
  String get msChecklistTitle => 'Before you send it';

  @override
  String get msCheckPhoto => 'Add at least one photo';

  @override
  String get msCheckDescription => 'Describe it in a few lines';

  @override
  String get msCheckPrice => 'Set a price';

  @override
  String get msCheckWeight => 'Enter the packed weight';

  @override
  String get msOrder => 'Order';

  @override
  String msOrderNumber(String number) {
    return 'Order $number';
  }

  @override
  String get msItems => 'Items';

  @override
  String get msOrderTotal => 'Total';

  @override
  String get msShipTo => 'Ship to';

  @override
  String get msCopyAddress => 'Copy address';

  @override
  String get msCopied => 'Copied';

  @override
  String get msShipment => 'Shipment';

  @override
  String get msStartPreparing => 'Start preparing';

  @override
  String get msMarkShipped => 'Mark shipped';

  @override
  String get msShipTitle => 'Shipping details';

  @override
  String get msShipHint => 'The customer gets these to track the parcel.';

  @override
  String get msCourier => 'Courier';

  @override
  String get msAwb => 'AWB / tracking number';

  @override
  String get msTrackingLink => 'Tracking link (optional)';

  @override
  String get msCancelOrder => 'Cancel order';

  @override
  String get msCancelOrderTitle => 'Cancel this order?';

  @override
  String get msCancelReason => 'Reason (the customer sees it)';

  @override
  String get histTitle => 'Consultation history';

  @override
  String get histSubtitle =>
      'Every session, with the customer\'s details and ways to follow up.';

  @override
  String get histSearch => 'Search name, phone or session ID';

  @override
  String get histFilterAll => 'All';

  @override
  String get histFilterFavourites => 'Favourites';

  @override
  String get histEmptyTitle => 'No sessions yet';

  @override
  String get histEmptyBody => 'Finished chats and calls show up here.';

  @override
  String get histEmptyFilter => 'Nothing matches';

  @override
  String get histLoadMore => 'Load more';

  @override
  String get histLoading => 'Loading…';

  @override
  String get histPerformance => 'Your performance';

  @override
  String get histNoteTitle => 'Private note';

  @override
  String get histNoteHint =>
      'Only you can see this — e.g. career question, follow up after Diwali';

  @override
  String get histCancel => 'Cancel';

  @override
  String get histSave => 'Save';

  @override
  String get histFirstSession => 'First session';

  @override
  String histSessionNumber(int n) {
    return 'Session $n';
  }

  @override
  String get histRepeatClient => 'Repeat client';

  @override
  String get histFavourite => 'Favourite';

  @override
  String get histCustomer => 'Customer';

  @override
  String get histBirthDate => 'Date of birth';

  @override
  String get histBirthPlace => 'Place of birth';

  @override
  String get histGender => 'Gender';

  @override
  String get histGenderMale => 'Male';

  @override
  String get histGenderFemale => 'Female';

  @override
  String get histDuration => 'Duration';

  @override
  String get histEarned => 'You earned';

  @override
  String get histRating => 'Rating';

  @override
  String get histStatusCompleted => 'Completed';

  @override
  String get histStatusCancelled => 'Cancelled';

  @override
  String get histStatusMissed => 'Missed';

  @override
  String get histStatusDeclined => 'Declined';

  @override
  String get histStatusNoShow => 'No show';

  @override
  String get histStatusFailed => 'Failed';

  @override
  String get histTagPickedFast => 'Picked on time (≤15s)';

  @override
  String get histTagPickedLate => 'Picked late';

  @override
  String get histTagShort => 'Short session (<2 min)';

  @override
  String get histTagEndedCustomer => 'Customer ended';

  @override
  String get histTagEndedYou => 'You ended';

  @override
  String get histTagEndedBalance => 'Ended: low balance';

  @override
  String get histTagEndedDisconnect => 'Disconnected';

  @override
  String get histTagRemedy => 'Remedy suggested';

  @override
  String get histOpenKundali => 'Open kundali';

  @override
  String get histSendRemedy => 'Send remedy';

  @override
  String get histChatAssistant => 'Chat assistant';

  @override
  String get histOpenChat => 'Open chat';

  @override
  String get dashActionHistory => 'History';

  @override
  String hostCallPublic(String name) {
    return 'Public call with $name';
  }

  @override
  String hostCallPrivate(String name) {
    return 'Private call with $name';
  }

  @override
  String hostCallConnecting(String name) {
    return '$name is coming on air…';
  }

  @override
  String get hostCallPrivateHint => 'Viewers can\'t hear either of you';

  @override
  String get hostCallPublicHint => 'Everyone watching hears you both';

  @override
  String get hostCallMute => 'Mute';

  @override
  String get hostCallUnmute => 'Unmute';

  @override
  String get hostCallEnd => 'End';

  @override
  String get hostCallSkip => 'Skip';

  @override
  String hostCallWaiting(int count) {
    return '$count waiting';
  }

  @override
  String get hostCallLineTitle => 'Call line';

  @override
  String get hostCallLineEmpty => 'Nobody is waiting';

  @override
  String get hostCallRemove => 'Remove';

  @override
  String get hostCallModePublic => 'Public';

  @override
  String get hostCallModePrivate => 'Private';

  @override
  String get earnTabCycle => 'This cycle';

  @override
  String earnNextPayout(String date) {
    return 'Next payout · $date';
  }

  @override
  String get earnEstimated => 'Estimated — final on payout day';

  @override
  String earnPaidEvery(int days) {
    return 'Paid every $days days';
  }

  @override
  String get earnFromTitle => 'Where it came from';

  @override
  String get earnDeductionsTitle => 'What came off';

  @override
  String get earnCustomersPaid => 'Customers paid';

  @override
  String get earnPlatformFee => 'Platform fee';

  @override
  String get earnGstOnFee => 'GST on platform fee';

  @override
  String get earnGateway => 'Gateway charge';

  @override
  String get earnYourShare => 'Your share';

  @override
  String get earnTds => 'TDS';

  @override
  String get earnPayoutLine => 'Payout';

  @override
  String earnClearingNote(String amount) {
    return '$amount still in the refund window — paid in a later cycle';
  }

  @override
  String earnOnHoldNote(String amount) {
    return '$amount on hold';
  }

  @override
  String get earnNothingYet => 'Nothing earned in this cycle yet';

  @override
  String earnItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get earnSvcConsultation => 'Consultations';

  @override
  String get earnSvcGift => 'Gifts';

  @override
  String get earnSvcPrediction => 'Predictions';

  @override
  String get earnSvcStore => 'Store sales';

  @override
  String get earnSvcRecommendation => 'Store recommendations';

  @override
  String get earnSvcBonus => 'Bonuses';

  @override
  String get earnSvcRefund => 'Refunds';

  @override
  String get earnSvcFine => 'Fines';

  @override
  String get earnLiveCall => 'Live call';

  @override
  String get earnStatusUpcoming => 'Upcoming';

  @override
  String get earnStatusClearing => 'Clearing';

  @override
  String get earnStatusReady => 'Ready';

  @override
  String get earnStatusOnHold => 'On hold';

  @override
  String get earnStatusProcessing => 'Processing';

  @override
  String get earnStatusCredited => 'Credited';

  @override
  String get earnStatusFailed => 'Failed';

  @override
  String earnClearsOn(String date) {
    return 'Ready on $date';
  }

  @override
  String earnMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get earnViewItems => 'See every item';

  @override
  String get salesTitle => 'Sales from your suggestions';

  @override
  String salesCardBody(int count, String amount) {
    return '$count orders · $amount earned';
  }

  @override
  String get salesEarned => 'Earned';

  @override
  String get salesOnTheWay => 'On the way';

  @override
  String get salesEmpty => 'Nothing sold through your suggestions yet';

  @override
  String salesYourShare(String percent) {
    return 'Your share $percent%';
  }

  @override
  String get salesOwnProduct => 'Your own product — paid as a store sale';

  @override
  String get salesStatusOrdered => 'Ordered';

  @override
  String get salesStatusOnTheWay => 'On the way';

  @override
  String get salesStatusDelivered => 'Delivered';

  @override
  String get salesStatusBooked => 'Booked';

  @override
  String get salesStatusPerformed => 'Performed';

  @override
  String get salesStatusCancelled => 'Cancelled';

  @override
  String get salesStatusReturned => 'Returned';

  @override
  String get lwStepKind => 'What';

  @override
  String get lwStepPhotos => 'Photos';

  @override
  String get lwStepDescribe => 'Describe';

  @override
  String get lwStepDetails => 'Details';

  @override
  String get lwStepPrice => 'Price';

  @override
  String get lwStepPreview => 'Review';

  @override
  String lwStepOf(int n, int total) {
    return 'Step $n of $total';
  }

  @override
  String get lwKindTitle => 'What are you listing?';

  @override
  String get lwKindProduct => 'A product';

  @override
  String get lwKindProductHint =>
      'Rudraksha, gemstones, yantras, samagri — shipped to the customer';

  @override
  String get lwKindService => 'A service';

  @override
  String get lwKindServiceHint =>
      'Poojas, havan, chadhava — you perform it for them';

  @override
  String get lwCategoryTitle => 'Which category?';

  @override
  String get lwTypeTitle => 'Which kind?';

  @override
  String get lwNoCategories => 'Nothing is open for this yet';

  @override
  String get lwPhotosTitle => 'Add photos';

  @override
  String get lwPhotosBody =>
      'Clear, bright photos sell. Each one uploads as soon as you pick it. The first is the cover — hold and drag to reorder.';

  @override
  String lwUploading(int percent) {
    return '$percent%';
  }

  @override
  String get lwUploadFailed => 'Not sent — tap to retry';

  @override
  String get lwDescribeTitle => 'Tell customers about it';

  @override
  String get lwVoiceHint => 'Tap the mic to speak instead of typing';

  @override
  String get lwListening => 'Listening… tap to stop';

  @override
  String get lwVoiceUnavailable => 'Speaking isn\'t available on this phone';

  @override
  String lwClaimsFound(String words) {
    return 'Take out promises like: $words';
  }

  @override
  String get lwDetailsTitle => 'A few details';

  @override
  String get lwPriceTitleProduct => 'Price & stock';

  @override
  String get lwPriceTitleService => 'Packages & price';

  @override
  String lwDiscount(int percent) {
    return '$percent% off';
  }

  @override
  String lwYouGet(String amount) {
    return 'You get ≈ $amount';
  }

  @override
  String lwYouGetHint(String fee) {
    return 'After the platform fee ($fee%) and GST on it';
  }

  @override
  String lwPackage(int n) {
    return 'Package $n';
  }

  @override
  String get lwPackageName => 'Package name';

  @override
  String get lwPackageNames => 'Names in the sankalp';

  @override
  String get lwPackageIncludes => 'What\'s included';

  @override
  String get lwPackageIncludesHint => 'Pooja + video, prasad…';

  @override
  String get lwPackageAdd => 'Add a package';

  @override
  String get lwPackageRemove => 'Remove package';

  @override
  String get lwPresetSingle => 'Single';

  @override
  String get lwPresetFamily => 'Family';

  @override
  String get lwPresetGrand => 'Grand';

  @override
  String get lwPreviewTitle => 'Check it the way a customer will see it';

  @override
  String get lwEdit => 'Edit';

  @override
  String lwFrom(String price) {
    return 'From $price';
  }

  @override
  String get lwNext => 'Next';

  @override
  String get lwBack => 'Back';

  @override
  String get lwSaving => 'Saving…';

  @override
  String lwSavedAt(String time) {
    return 'Saved $time';
  }

  @override
  String get lwOffline => 'Offline — kept on this phone';

  @override
  String get lwSaveFailed => 'Couldn\'t save — trying again';

  @override
  String get lwSavedOnPhone => 'Kept on this phone';

  @override
  String get lwRestored => 'We kept what you were typing';

  @override
  String get lwNeedKind => 'Choose a product or a service';

  @override
  String get lwNeedCategory => 'Choose a category';

  @override
  String get lwNeedType => 'Choose which kind';

  @override
  String get lwPhotosUploading => 'Wait for the photos to finish uploading';

  @override
  String get lwFixProblems => 'A few things to fix — they\'re marked';

  @override
  String get earnPaidEveryLabel => 'Paid every';

  @override
  String earnDays(int days) {
    return '$days days';
  }

  @override
  String get homeScorecard => 'Scorecard';

  @override
  String homeTodayLine(int sessions, String talk, String online) {
    String _temp0 = intl.Intl.pluralLogic(
      sessions,
      locale: localeName,
      other: '$sessions sessions',
      one: '1 session',
    );
    return '$_temp0 · $talk talk · $online online';
  }

  @override
  String dashProfileLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count things left to add',
      one: '1 thing left to add',
    );
    return '$_temp0';
  }

  @override
  String liveCallPhotosTitle(String name) {
    return 'Photos · only you and $name see them';
  }

  @override
  String get liveCallPhotoCamera => 'Take a photo';

  @override
  String get liveCallPhotoGallery => 'Choose from gallery';

  @override
  String get linkUnavailable => 'This link is no longer available';

  @override
  String get remedySourceStore => 'From our store';

  @override
  String get remedySourceMine => 'My listings';

  @override
  String get remedyNewListing => 'New listing';

  @override
  String get remedyEditForClient => 'Edit for this client';

  @override
  String get remedyPickCustomerFirst => 'Choose the client first';

  @override
  String get remedyAfterApproval =>
      'Your client gets this once our team approves it.';

  @override
  String get remedyQueued => 'Saved — it goes to your client once approved';

  @override
  String get remedyStatusPending => 'Awaiting approval';

  @override
  String remedyForClient(String name) {
    return 'For $name';
  }

  @override
  String get remedySetUpStore =>
      'Set up your store to suggest your own remedies.';

  @override
  String get remedyStoreSetUpAction => 'Set up store';

  @override
  String get remedyNoListings => 'You have no listings yet.';
}
