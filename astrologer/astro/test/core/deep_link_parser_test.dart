import 'package:flutter_test/flutter_test.dart';
import 'package:astro/src/core/deeplink/deep_link_parser.dart';

void main() {
  test('a message about a booked pooja opens its chat', () {
    expect(
      locationForRaw('talkacharya://store/bookings/b-1/chat'),
      '/my-store/bookings/b-1/chat',
    );
    expect(
      locationForRaw('talkacharya://astro/store/consults/c1'),
      '/my-store',
    );
  });

  group('locationForUri — custom scheme', () {
    final cases = <String, String?>{
      'talkacharya://home': '/home',
      'talkacharya://requests': '/requests',
      'talkacharya://earnings': '/earnings',
      'talkacharya://payouts': '/earnings',
      'talkacharya://chats': '/chats',
      'talkacharya://chats/abc-123': '/chats/abc-123',
      'talkacharya://assistant': '/assistant',
      'talkacharya://assistant/t-1': '/assistant/t-1',
      'talkacharya://my-store': '/my-store',
      'talkacharya://my-store/products/p-1': '/my-store/listings/p-1',
      'talkacharya://my-store/orders/o-1': '/my-store/orders/o-1',
      'talkacharya://requests/abc-123': '/requests/abc-123',
      // a consultation link (incoming-request push) → the request screen, which
      // accepts or bounces into the room by status
      'talkacharya://consultations/abc-123': '/requests/abc-123',
      'talkacharya://consultation/abc-123': '/requests/abc-123',
      'talkacharya://notifications': '/notifications',
      'talkacharya://feedback': '/feedback',
      'talkacharya://onboarding': '/onboarding',
      'talkacharya://profile': '/profile',
      'talkacharya://profile/kyc': '/profile/kyc',
      'talkacharya://profile/reviews': '/profile/reviews',
      'talkacharya://reviews': '/profile/reviews',
      'talkacharya://live': '/go-live',
      'talkacharya://unknown-thing': null,
      'talkacharya://': null,
    };
    cases.forEach((raw, expected) {
      test(raw, () => expect(locationForUri(Uri.parse(raw)), expected));
    });
  });

  group('locationForUri — https App Links', () {
    final cases = <String, String?>{
      // On the web this app lives under /astrologer: the site and the customer
      // app share the domain.
      'https://talkacharya.com/astrologer/requests': '/requests',
      'https://dev.talkacharya.com/astrologer/earnings': '/earnings',
      'https://talkacharya.com/astrologer/chats/xyz': '/chats/xyz',
      'https://talkacharya.com/astrologer/profile/kyc': '/profile/kyc',
      'https://talkacharya.com/astrologer/profile/calls': '/profile/calls',
      'https://talkacharya.com/astrologer': '/home',
      'https://talkacharya.com/astrologer/': '/home',
      // not this app's: the site, and the customer app's paths
      'https://talkacharya.com/requests': null,
      'https://talkacharya.com/astrologers/abc': null,
      'https://talkacharya.com/r/ABC123': null,
      'https://talkacharya.com/': null,
      'https://talkacharya.com': null,
    };
    cases.forEach((raw, expected) {
      test(raw, () => expect(locationForUri(Uri.parse(raw)), expected));
    });
  });

  group('locationForRaw', () {
    test('null / empty / junk → null', () {
      expect(locationForRaw(null), isNull);
      expect(locationForRaw(''), isNull);
      expect(locationForRaw('   '), isNull);
    });
    test('valid string parses', () {
      expect(locationForRaw('talkacharya://requests'), '/requests');
    });
  });

  test('its own scheme opens the same pages as the shared one', () {
    expect(locationForRaw('talkacharya-astro://requests/r1'), '/requests/r1');
    expect(locationForRaw('talkacharya-astro://earnings'), '/earnings');
  });

  test('links from the store open their pages', () {
    expect(
      locationForRaw('talkacharya://seller/orders/so1'),
      '/my-store/orders/so1',
    );
    expect(locationForRaw('talkacharya://seller'), '/my-store');
    expect(
      locationForRaw('talkacharya://astro/store/consults/c1'),
      '/my-store',
    );
  });
}
