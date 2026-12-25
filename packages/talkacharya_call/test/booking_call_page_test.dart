import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:talkacharya_call/talkacharya_call.dart';

Map<String, dynamic> _call(String status, {bool customer = true}) => {
  'id': 'c1',
  'booking': 'b1',
  'title': 'Rudrabhishek',
  'channel': 'voice',
  'status': status,
  'role': customer ? 'customer' : 'astrologer',
  'peer': {'name': customer ? 'Acharya Ji' : 'Asha'},
};

const _join = {
  'room': 'c1',
  'signaling_channel': 'call:c1',
  'role': 'customer',
  'initiator': true,
  'ice_servers': <Object>[],
};

/// The server, and everything asked of it.
class _Server {
  Map<String, dynamic> call = const {};
  final asked = <String>[];

  BookingCallApi get api => BookingCallApi((method, path, [data]) async {
    asked.add('$method ${path.replaceFirst('/booking-calls/c1', '')}'.trim());
    return path.endsWith('accept') || path.endsWith('join') ? _join : call;
  });
}

void main() {
  late _Server server;
  late CallHub hub;
  late StreamController<BookingCall> news;
  late List<String> heard;
  late List<bool> ringbacks;

  setUp(() {
    server = _Server();
    hub = CallHub();
    news = StreamController.broadcast();
    heard = [];
    ringbacks = [];
  });

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> open(
    WidgetTester tester, {
    BookingCall? placed,
    bool answer = false,
  }) async {
    final nav = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      MaterialApp(navigatorKey: nav, home: const Text('home')),
    );
    unawaited(
      nav.currentState!.push(
        MaterialPageRoute<void>(
          builder: (_) => BookingCallPage(
            callId: 'c1',
            placed: placed,
            answer: answer,
            api: server.api,
            hub: hub,
            changes: news.stream,
            onRinging: () => heard.add('ring'),
            onSettled: () => heard.add('quiet'),
            onOver: (c) => heard.add(c.status),
            engine: (backend, {required telecomId, required ringback}) {
              ringbacks.add(ringback);
              return CallController(
                backend: backend,
                signaling: _Signals(),
                engine: _NoMedia(),
                permissions: _NoMic(),
                ringback: ringback,
              );
            },
          ),
        ),
      ),
    );
    await settle(tester);
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 1));
    });
  }

  testWidgets('the customer sees who is calling, and answers', (tester) async {
    server.call = _call('ringing');
    await open(tester);
    expect(find.text('Acharya Ji'), findsOneWidget);
    expect(find.textContaining('Rudrabhishek'), findsOneWidget);
    expect(heard, ['ring']);

    await tester.tap(find.byIcon(Icons.call_rounded));
    await settle(tester);
    expect(server.asked, contains('POST /accept'));
    expect(
      server.asked,
      isNot(contains('POST /join')),
      reason: 'answering already said how to join',
    );
    expect(heard, contains('quiet'));
    expect(hub.isFor('booking-c1'), isTrue);
  });

  testWidgets('declining tells the server and closes', (tester) async {
    server.call = _call('ringing');
    await open(tester);
    await tester.tap(find.byIcon(Icons.call_end_rounded));
    await settle(tester);
    expect(server.asked, contains('POST /end'));
    expect(find.text('home'), findsOneWidget);
    expect(hub.hasCall, isFalse);
  });

  testWidgets('it closes itself when the astrologer gives up', (tester) async {
    server.call = _call('ringing');
    await open(tester);
    news.add(BookingCall.fromMap(_call('cancelled')));
    await settle(tester);
    expect(heard.last, 'cancelled');
    expect(find.text('home'), findsOneWidget);
  });

  testWidgets('answered from a headset, it goes straight in', (tester) async {
    server.call = _call('ringing');
    await open(tester, answer: true);
    expect(server.asked, contains('POST /accept'));
    expect(heard, isNot(contains('ring')));
  });

  testWidgets('the astrologer waits, then is through on the answer', (
    tester,
  ) async {
    server.call = _call('ringing', customer: false);
    await open(
      tester,
      placed: BookingCall.fromMap(_call('ringing', customer: false)),
    );
    expect(ringbacks, [true]);
    expect(server.asked, isNot(contains('POST /join')));

    news.add(BookingCall.fromMap(_call('accepted', customer: false)));
    await settle(tester);
    expect(server.asked, contains('POST /join'));
    expect(ringbacks, hasLength(1), reason: 'the same call, not a second');
  });

  testWidgets('leaving while it rings hangs up', (tester) async {
    server.call = _call('ringing', customer: false);
    await open(
      tester,
      placed: BookingCall.fromMap(_call('ringing', customer: false)),
    );
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    expect(server.asked, contains('POST /end'));
    expect(hub.hasCall, isFalse);
  });

  test('a ring says whose it is', () {
    expect(BookingCall.idFromRing('booking-c1'), 'c1');
    expect(BookingCall.idFromRing('5f0c-consultation'), isNull);
  });
}

class _Signals implements CallSignaling {
  @override
  Stream<Map<String, dynamic>> frames(String channel) => const Stream.empty();
  @override
  Future<void> publish(String channel, Map<String, dynamic> data) async {}
}

/// Refused, so the call stops short of any device.
class _NoMic implements CallPermissions {
  @override
  Future<MediaPermission> requestMicrophone() async => MediaPermission.denied;
  @override
  Future<MediaPermission> requestCamera() async => MediaPermission.denied;
  @override
  Future<void> openSettings() async {}
}

class _NoMedia implements RtcEngine {
  @override
  Stream<RtcVideoStream?> get localVideo => const Stream.empty();
  @override
  dynamic noSuchMethod(Invocation invocation) => Future<void>.value();
}
