/// A country a customer can sign in from: its dialling code and its name.
class Country {
  const Country(this.iso, this.dial, this.en, this.hi);

  /// ISO 3166 two-letter code.
  final String iso;

  /// Dialling code without the "+".
  final String dial;
  final String en;
  final String hi;

  static const india = Country('IN', '91', 'India', 'भारत');

  bool get isIndia => iso == 'IN';

  /// The flag emoji, made of the two letters of [iso].
  String get flag =>
      String.fromCharCodes(iso.codeUnits.map((c) => c - 0x41 + 0x1F1E6));

  String name(String language) => language == 'hi' ? hi : en;

  /// The most digits a number can have after the dialling code (E.164: 15 in all).
  int get maxDigits => isIndia ? 10 : 15 - dial.length;

  /// Enough digits to ask for a code. The exact length is only known for India.
  bool accepts(String digits) => isIndia
      ? digits.length == 10
      : digits.length >= 5 && digits.length <= maxDigits;

  /// The number as "+441234…". The 0 people dial inside their own country is
  /// dropped, except where it is part of the number.
  String number(String digits) {
    const keepsZero = {'39', '378', '225', '242', '241'};
    final national = keepsZero.contains(dial)
        ? digits
        : digits.replaceFirst(RegExp('^0+'), '');
    return '+$dial$national';
  }

  /// Found by a name in either language, the ISO code, or "44" / "+44".
  bool matches(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    final digits = q.replaceFirst('+', '');
    return en.toLowerCase().contains(q) ||
        hi.contains(q) ||
        iso.toLowerCase() == q ||
        (int.tryParse(digits) != null && dial.startsWith(digits));
  }

  @override
  bool operator ==(Object other) => other is Country && other.iso == iso;

  @override
  int get hashCode => iso.hashCode;
}

/// Every country with a dialling code, by its English name.
const kCountries = <Country>[
  Country('AF', '93', 'Afghanistan', 'अफ़गानिस्तान'),
  Country('AX', '358', 'Åland Islands', 'एलैंड द्वीपसमूह'),
  Country('AL', '355', 'Albania', 'अल्बानिया'),
  Country('DZ', '213', 'Algeria', 'अल्जीरिया'),
  Country('AS', '1', 'American Samoa', 'अमेरिकी समोआ'),
  Country('AD', '376', 'Andorra', 'एंडोरा'),
  Country('AO', '244', 'Angola', 'अंगोला'),
  Country('AI', '1', 'Anguilla', 'एंग्विला'),
  Country('AG', '1', 'Antigua & Barbuda', 'एंटिगुआ और बरबुडा'),
  Country('AR', '54', 'Argentina', 'अर्जेंटीना'),
  Country('AM', '374', 'Armenia', 'आर्मेनिया'),
  Country('AW', '297', 'Aruba', 'अरूबा'),
  Country('AC', '247', 'Ascension Island', 'असेंशन द्वीप'),
  Country('AU', '61', 'Australia', 'ऑस्ट्रेलिया'),
  Country('AT', '43', 'Austria', 'ऑस्ट्रिया'),
  Country('AZ', '994', 'Azerbaijan', 'अज़रबैजान'),
  Country('BS', '1', 'Bahamas', 'बहामास'),
  Country('BH', '973', 'Bahrain', 'बहरीन'),
  Country('BD', '880', 'Bangladesh', 'बांग्लादेश'),
  Country('BB', '1', 'Barbados', 'बारबाडोस'),
  Country('BY', '375', 'Belarus', 'बेलारूस'),
  Country('BE', '32', 'Belgium', 'बेल्जियम'),
  Country('BZ', '501', 'Belize', 'बेलीज़'),
  Country('BJ', '229', 'Benin', 'बेनिन'),
  Country('BM', '1', 'Bermuda', 'बरमूडा'),
  Country('BT', '975', 'Bhutan', 'भूटान'),
  Country('BO', '591', 'Bolivia', 'बोलीविया'),
  Country('BA', '387', 'Bosnia & Herzegovina', 'बोस्निया और हर्ज़ेगोविना'),
  Country('BW', '267', 'Botswana', 'बोत्स्वाना'),
  Country('BR', '55', 'Brazil', 'ब्राज़ील'),
  Country(
    'IO',
    '246',
    'British Indian Ocean Territory',
    'ब्रिटिश हिंद महासागरीय क्षेत्र',
  ),
  Country('VG', '1', 'British Virgin Islands', 'ब्रिटिश वर्जिन द्वीपसमूह'),
  Country('BN', '673', 'Brunei', 'ब्रूनेई'),
  Country('BG', '359', 'Bulgaria', 'बुल्गारिया'),
  Country('BF', '226', 'Burkina Faso', 'बुर्किना फ़ासो'),
  Country('BI', '257', 'Burundi', 'बुरुंडी'),
  Country('KH', '855', 'Cambodia', 'कंबोडिया'),
  Country('CM', '237', 'Cameroon', 'कैमरून'),
  Country('CA', '1', 'Canada', 'कनाडा'),
  Country('CV', '238', 'Cape Verde', 'केप वर्ड'),
  Country('BQ', '599', 'Caribbean Netherlands', 'कैरिबियन नीदरलैंड'),
  Country('KY', '1', 'Cayman Islands', 'कैमेन द्वीपसमूह'),
  Country('CF', '236', 'Central African Republic', 'मध्य अफ़्रीकी गणराज्य'),
  Country('TD', '235', 'Chad', 'चाड'),
  Country('CL', '56', 'Chile', 'चिली'),
  Country('CN', '86', 'China', 'चीन'),
  Country('CX', '61', 'Christmas Island', 'क्रिसमस द्वीप'),
  Country('CC', '61', 'Cocos (Keeling) Islands', 'कोकोस (कीलिंग) द्वीपसमूह'),
  Country('CO', '57', 'Colombia', 'कोलंबिया'),
  Country('KM', '269', 'Comoros', 'कोमोरोस'),
  Country('CG', '242', 'Congo - Brazzaville', 'कांगो – ब्राज़ाविल'),
  Country('CD', '243', 'Congo - Kinshasa', 'कांगो - किंशासा'),
  Country('CK', '682', 'Cook Islands', 'कुक द्वीपसमूह'),
  Country('CR', '506', 'Costa Rica', 'कोस्टारिका'),
  Country('HR', '385', 'Croatia', 'क्रोएशिया'),
  Country('CU', '53', 'Cuba', 'क्यूबा'),
  Country('CW', '599', 'Curaçao', 'कुरासाओ'),
  Country('CY', '357', 'Cyprus', 'साइप्रस'),
  Country('CZ', '420', 'Czechia', 'चेकिया'),
  Country('CI', '225', 'Côte d’Ivoire', 'कोत दिवुआर'),
  Country('DK', '45', 'Denmark', 'डेनमार्क'),
  Country('DJ', '253', 'Djibouti', 'जिबूती'),
  Country('DM', '1', 'Dominica', 'डोमिनिका'),
  Country('DO', '1', 'Dominican Republic', 'डोमिनिकन गणराज्य'),
  Country('EC', '593', 'Ecuador', 'इक्वाडोर'),
  Country('EG', '20', 'Egypt', 'मिस्र'),
  Country('SV', '503', 'El Salvador', 'अल सल्वाडोर'),
  Country('GQ', '240', 'Equatorial Guinea', 'इक्वेटोरियल गिनी'),
  Country('ER', '291', 'Eritrea', 'इरिट्रिया'),
  Country('EE', '372', 'Estonia', 'एस्टोनिया'),
  Country('SZ', '268', 'Eswatini', 'एस्वाटिनी'),
  Country('ET', '251', 'Ethiopia', 'इथियोपिया'),
  Country('FK', '500', 'Falkland Islands', 'फ़ॉकलैंड द्वीपसमूह'),
  Country('FO', '298', 'Faroe Islands', 'फ़ेरो द्वीपसमूह'),
  Country('FJ', '679', 'Fiji', 'फ़िजी'),
  Country('FI', '358', 'Finland', 'फ़िनलैंड'),
  Country('FR', '33', 'France', 'फ़्रांस'),
  Country('GF', '594', 'French Guiana', 'फ़्रेंच गुयाना'),
  Country('PF', '689', 'French Polynesia', 'फ़्रेंच पोलिनेशिया'),
  Country('GA', '241', 'Gabon', 'गैबॉन'),
  Country('GM', '220', 'Gambia', 'गाम्बिया'),
  Country('GE', '995', 'Georgia', 'जॉर्जिया'),
  Country('DE', '49', 'Germany', 'जर्मनी'),
  Country('GH', '233', 'Ghana', 'घाना'),
  Country('GI', '350', 'Gibraltar', 'जिब्राल्टर'),
  Country('GR', '30', 'Greece', 'यूनान'),
  Country('GL', '299', 'Greenland', 'ग्रीनलैंड'),
  Country('GD', '1', 'Grenada', 'ग्रेनाडा'),
  Country('GP', '590', 'Guadeloupe', 'ग्वाडेलूप'),
  Country('GU', '1', 'Guam', 'गुआम'),
  Country('GT', '502', 'Guatemala', 'ग्वाटेमाला'),
  Country('GG', '44', 'Guernsey', 'गर्नसी'),
  Country('GN', '224', 'Guinea', 'गिनी'),
  Country('GW', '245', 'Guinea-Bissau', 'गिनी-बिसाउ'),
  Country('GY', '592', 'Guyana', 'गुयाना'),
  Country('HT', '509', 'Haiti', 'हैती'),
  Country('HN', '504', 'Honduras', 'होंडूरास'),
  Country(
    'HK',
    '852',
    'Hong Kong SAR China',
    'हाँग काँग (चीन विशेष प्रशासनिक क्षेत्र)',
  ),
  Country('HU', '36', 'Hungary', 'हंगरी'),
  Country('IS', '354', 'Iceland', 'आइसलैंड'),
  Country('IN', '91', 'India', 'भारत'),
  Country('ID', '62', 'Indonesia', 'इंडोनेशिया'),
  Country('IR', '98', 'Iran', 'ईरान'),
  Country('IQ', '964', 'Iraq', 'इराक'),
  Country('IE', '353', 'Ireland', 'आयरलैंड'),
  Country('IM', '44', 'Isle of Man', 'आइल ऑफ़ मैन'),
  Country('IL', '972', 'Israel', 'इज़राइल'),
  Country('IT', '39', 'Italy', 'इटली'),
  Country('JM', '1', 'Jamaica', 'जमैका'),
  Country('JP', '81', 'Japan', 'जापान'),
  Country('JE', '44', 'Jersey', 'जर्सी'),
  Country('JO', '962', 'Jordan', 'जॉर्डन'),
  Country('KZ', '7', 'Kazakhstan', 'कज़ाखस्तान'),
  Country('KE', '254', 'Kenya', 'केन्या'),
  Country('KI', '686', 'Kiribati', 'किरिबाती'),
  Country('XK', '383', 'Kosovo', 'कोसोवो'),
  Country('KW', '965', 'Kuwait', 'कुवैत'),
  Country('KG', '996', 'Kyrgyzstan', 'किर्गिज़स्तान'),
  Country('LA', '856', 'Laos', 'लाओस'),
  Country('LV', '371', 'Latvia', 'लातविया'),
  Country('LB', '961', 'Lebanon', 'लेबनान'),
  Country('LS', '266', 'Lesotho', 'लेसोथो'),
  Country('LR', '231', 'Liberia', 'लाइबेरिया'),
  Country('LY', '218', 'Libya', 'लीबिया'),
  Country('LI', '423', 'Liechtenstein', 'लिचेंस्टीन'),
  Country('LT', '370', 'Lithuania', 'लिथुआनिया'),
  Country('LU', '352', 'Luxembourg', 'लग्ज़मबर्ग'),
  Country('MO', '853', 'Macao SAR China', 'मकाऊ (विशेष प्रशासनिक क्षेत्र चीन)'),
  Country('MG', '261', 'Madagascar', 'मेडागास्कर'),
  Country('MW', '265', 'Malawi', 'मलावी'),
  Country('MY', '60', 'Malaysia', 'मलेशिया'),
  Country('MV', '960', 'Maldives', 'मालदीव'),
  Country('ML', '223', 'Mali', 'माली'),
  Country('MT', '356', 'Malta', 'माल्टा'),
  Country('MH', '692', 'Marshall Islands', 'मार्शल द्वीपसमूह'),
  Country('MQ', '596', 'Martinique', 'मार्टीनिक'),
  Country('MR', '222', 'Mauritania', 'मॉरिटानिया'),
  Country('MU', '230', 'Mauritius', 'मॉरीशस'),
  Country('YT', '262', 'Mayotte', 'मायोते'),
  Country('MX', '52', 'Mexico', 'मैक्सिको'),
  Country('FM', '691', 'Micronesia', 'माइक्रोनेशिया'),
  Country('MD', '373', 'Moldova', 'मॉल्डोवा'),
  Country('MC', '377', 'Monaco', 'मोनाको'),
  Country('MN', '976', 'Mongolia', 'मंगोलिया'),
  Country('ME', '382', 'Montenegro', 'मोंटेनेग्रो'),
  Country('MS', '1', 'Montserrat', 'मोंटसेरात'),
  Country('MA', '212', 'Morocco', 'मोरक्को'),
  Country('MZ', '258', 'Mozambique', 'मोज़ांबिक'),
  Country('MM', '95', 'Myanmar (Burma)', 'म्यांमार (बर्मा)'),
  Country('NA', '264', 'Namibia', 'नामीबिया'),
  Country('NR', '674', 'Nauru', 'नाउरु'),
  Country('NP', '977', 'Nepal', 'नेपाल'),
  Country('NL', '31', 'Netherlands', 'नीदरलैंड'),
  Country('NC', '687', 'New Caledonia', 'न्यू कैलेडोनिया'),
  Country('NZ', '64', 'New Zealand', 'न्यूज़ीलैंड'),
  Country('NI', '505', 'Nicaragua', 'निकारागुआ'),
  Country('NE', '227', 'Niger', 'नाइजर'),
  Country('NG', '234', 'Nigeria', 'नाइजीरिया'),
  Country('NU', '683', 'Niue', 'नीयू'),
  Country('NF', '672', 'Norfolk Island', 'नॉरफ़ॉक द्वीप'),
  Country('KP', '850', 'North Korea', 'उत्तर कोरिया'),
  Country('MK', '389', 'North Macedonia', 'उत्तरी मकदूनिया'),
  Country('MP', '1', 'Northern Mariana Islands', 'उत्तरी मारियाना द्वीपसमूह'),
  Country('NO', '47', 'Norway', 'नॉर्वे'),
  Country('OM', '968', 'Oman', 'ओमान'),
  Country('PK', '92', 'Pakistan', 'पाकिस्तान'),
  Country('PW', '680', 'Palau', 'पलाऊ'),
  Country('PS', '970', 'Palestinian Territories', 'फ़िलिस्तीनी क्षेत्र'),
  Country('PA', '507', 'Panama', 'पनामा'),
  Country('PG', '675', 'Papua New Guinea', 'पापुआ न्यू गिनी'),
  Country('PY', '595', 'Paraguay', 'पराग्वे'),
  Country('PE', '51', 'Peru', 'पेरू'),
  Country('PH', '63', 'Philippines', 'फ़िलिपींस'),
  Country('PL', '48', 'Poland', 'पोलैंड'),
  Country('PT', '351', 'Portugal', 'पुर्तगाल'),
  Country('PR', '1', 'Puerto Rico', 'पोर्टो रिको'),
  Country('QA', '974', 'Qatar', 'क़तर'),
  Country('RO', '40', 'Romania', 'रोमानिया'),
  Country('RU', '7', 'Russia', 'रूस'),
  Country('RW', '250', 'Rwanda', 'रवांडा'),
  Country('RE', '262', 'Réunion', 'रियूनियन'),
  Country('WS', '685', 'Samoa', 'समोआ'),
  Country('SM', '378', 'San Marino', 'सैन मेरीनो'),
  Country('SA', '966', 'Saudi Arabia', 'सऊदी अरब'),
  Country('SN', '221', 'Senegal', 'सेनेगल'),
  Country('RS', '381', 'Serbia', 'सर्बिया'),
  Country('SC', '248', 'Seychelles', 'सेशेल्स'),
  Country('SL', '232', 'Sierra Leone', 'सिएरा लियोन'),
  Country('SG', '65', 'Singapore', 'सिंगापुर'),
  Country('SX', '1', 'Sint Maarten', 'सिंट मार्टिन'),
  Country('SK', '421', 'Slovakia', 'स्लोवाकिया'),
  Country('SI', '386', 'Slovenia', 'स्लोवेनिया'),
  Country('SB', '677', 'Solomon Islands', 'सोलोमन द्वीपसमूह'),
  Country('SO', '252', 'Somalia', 'सोमालिया'),
  Country('ZA', '27', 'South Africa', 'दक्षिण अफ़्रीका'),
  Country('KR', '82', 'South Korea', 'दक्षिण कोरिया'),
  Country('SS', '211', 'South Sudan', 'दक्षिण सूडान'),
  Country('ES', '34', 'Spain', 'स्पेन'),
  Country('LK', '94', 'Sri Lanka', 'श्रीलंका'),
  Country('BL', '590', 'St. Barthélemy', 'सेंट बार्थेलेमी'),
  Country(
    'SH',
    '290',
    'St. Helena, Ascension & Tristan da Cunha',
    'सेंट हेलेना',
  ),
  Country('KN', '1', 'St. Kitts & Nevis', 'सेंट किट्स और नेविस'),
  Country('LC', '1', 'St. Lucia', 'सेंट लूसिया'),
  Country('MF', '590', 'St. Martin', 'सेंट मार्टिन'),
  Country('PM', '508', 'St. Pierre & Miquelon', 'सेंट पिएरे और मिक्वेलान'),
  Country('VC', '1', 'St. Vincent & Grenadines', 'सेंट विंसेंट और ग्रेनाडाइंस'),
  Country('SD', '249', 'Sudan', 'सूडान'),
  Country('SR', '597', 'Suriname', 'सूरीनाम'),
  Country('SJ', '47', 'Svalbard & Jan Mayen', 'स्वालबार्ड और जान मायेन'),
  Country('SE', '46', 'Sweden', 'स्वीडन'),
  Country('CH', '41', 'Switzerland', 'स्विट्ज़रलैंड'),
  Country('SY', '963', 'Syria', 'सीरिया'),
  Country('ST', '239', 'São Tomé & Príncipe', 'साओ टोम और प्रिंसिपे'),
  Country('TW', '886', 'Taiwan', 'ताइवान'),
  Country('TJ', '992', 'Tajikistan', 'ताजिकिस्तान'),
  Country('TZ', '255', 'Tanzania', 'तंज़ानिया'),
  Country('TH', '66', 'Thailand', 'थाईलैंड'),
  Country('TL', '670', 'Timor-Leste', 'तिमोर-लेस्त'),
  Country('TG', '228', 'Togo', 'टोगो'),
  Country('TK', '690', 'Tokelau', 'तोकेलाउ'),
  Country('TO', '676', 'Tonga', 'टोंगा'),
  Country('TT', '1', 'Trinidad & Tobago', 'त्रिनिदाद और टोबैगो'),
  Country('TA', '290', 'Tristan da Cunha', 'ट्रिस्टन दा कुना'),
  Country('TN', '216', 'Tunisia', 'ट्यूनीशिया'),
  Country('TM', '993', 'Turkmenistan', 'तुर्कमेनिस्तान'),
  Country('TC', '1', 'Turks & Caicos Islands', 'तुर्क और कैकोज़ द्वीपसमूह'),
  Country('TV', '688', 'Tuvalu', 'तुवालू'),
  Country('TR', '90', 'Türkiye', 'तुर्किये'),
  Country('VI', '1', 'U.S. Virgin Islands', 'यू॰एस॰ वर्जिन द्वीपसमूह'),
  Country('UG', '256', 'Uganda', 'युगांडा'),
  Country('UA', '380', 'Ukraine', 'यूक्रेन'),
  Country('AE', '971', 'United Arab Emirates', 'संयुक्त अरब अमीरात'),
  Country('GB', '44', 'United Kingdom', 'यूनाइटेड किंगडम'),
  Country('US', '1', 'United States', 'संयुक्त राज्य'),
  Country('UY', '598', 'Uruguay', 'उरूग्वे'),
  Country('UZ', '998', 'Uzbekistan', 'उज़्बेकिस्तान'),
  Country('VU', '678', 'Vanuatu', 'वनुआतू'),
  Country('VA', '39', 'Vatican City', 'वेटिकन सिटी'),
  Country('VE', '58', 'Venezuela', 'वेनेज़ुएला'),
  Country('VN', '84', 'Vietnam', 'वियतनाम'),
  Country('WF', '681', 'Wallis & Futuna', 'वालिस और फ़्यूचूना'),
  Country('EH', '212', 'Western Sahara', 'पश्चिमी सहारा'),
  Country('YE', '967', 'Yemen', 'यमन'),
  Country('ZM', '260', 'Zambia', 'ज़ाम्बिया'),
  Country('ZW', '263', 'Zimbabwe', 'ज़िम्बाब्वे'),
];

/// Shown first: where most customers outside India live.
const kPopularCountries = <String>[
  'IN',
  'US',
  'GB',
  'CA',
  'AU',
  'AE',
  'SG',
  'NZ',
  'NP',
];
