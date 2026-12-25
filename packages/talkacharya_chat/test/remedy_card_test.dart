import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:talkacharya_chat/talkacharya_chat.dart';

Map<String, dynamic> _offer({String status = 'sent', String? order}) => {
  'id': 'r1',
  'status': status,
  'kind': 'service',
  'title': 'Morning pooja',
  'slug': 'morning-pooja',
  'image': '',
  'note': 'Join at 6',
  'price': '950.00',
  'compare_at': '1200.00',
  'currency': 'INR',
  'order_id': order,
};

ChatMessage _message([Map<String, dynamic>? offer]) => ChatMessage(
  id: 'm1',
  seq: 1,
  senderRole: ParticipantRole.system,
  type: 'remedy_ref',
  body: 'Remedy suggested: Morning pooja',
  meta: {'remedy': offer ?? _offer()},
);

Future<void> _tick() => Future<void>.delayed(const Duration(milliseconds: 20));

void main() {
  group('the card keeps up with the remedy', () {
    test('an old card opens with where the remedy stands now', () async {
      final t = _Transport([_message()])
        ..now = [_offer(status: 'completed', order: 'o1')];
      final c = _room(t, _Realtime());
      await c.start();
      await _tick();
      expect(c.state.messages.single.remedy!.status, 'completed');
      expect(c.state.messages.single.remedy!.orderId, 'o1');
      await c.close();
    });

    test('it changes while the room is open, and is not undone', () async {
      final rt = _Realtime();
      final c = _room(_Transport([_message()]), rt);
      await c.start();
      await _tick();
      rt.emit({
        'type': 'remedy.updated',
        'data': _offer(status: 'booked', order: 'o1'),
      });
      await _tick();
      expect(c.state.messages.single.remedy!.status, 'booked');
      // the same message again, as it was when suggested
      rt.emit({'type': 'message.new', 'data': _message().toMap()});
      await _tick();
      expect(c.state.messages.single.remedy!.status, 'booked');
      await c.close();
    });
  });

  Future<List<RemedyOffer>> pump(
    WidgetTester tester,
    ChatMessage message, {
    bool canOpen = true,
  }) async {
    final opened = <RemedyOffer>[];
    final c = _room(_Transport(const []), _Realtime());
    addTearDown(c.close);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MessageBubble(
            message: message,
            controller: c,
            onOpenRemedy: canOpen ? opened.add : null,
          ),
        ),
      ),
    );
    return opened;
  }

  testWidgets('a waiting remedy can be booked from the card', (tester) async {
    final opened = await pump(tester, _message());
    expect(find.text('Morning pooja'), findsOneWidget);
    expect(find.text('Join at 6'), findsOneWidget);
    expect(find.textContaining('950'), findsOneWidget);
    await tester.tap(find.text('Book now'));
    expect(opened.single.slug, 'morning-pooja');
  });

  testWidgets('once booked it shows that and opens the booking', (
    tester,
  ) async {
    final opened = await pump(
      tester,
      _message(_offer(status: 'booked', order: 'o1')),
    );
    expect(find.text('Booked'), findsOneWidget);
    expect(find.text('Book now'), findsNothing);
    await tester.tap(find.text('View booking'));
    expect(opened.single.orderId, 'o1');
  });

  testWidgets('expired, or on the astrologer side, there is no button', (
    tester,
  ) async {
    await pump(tester, _message(_offer(status: 'expired')));
    expect(find.text('Expired'), findsOneWidget);
    expect(find.text('Book now'), findsNothing);
    await pump(tester, _message(), canOpen: false);
    expect(find.text('Book now'), findsNothing);
  });

  group('the chat of a booked pooja', () {
    bool? canType(WidgetTester tester) =>
        tester.widget<TextField>(find.byType(TextField)).enabled;

    Future<_Realtime> open(WidgetTester tester, {required bool isOpen}) async {
      final rt = _Realtime();
      final c = _room(
        _Transport(const [
          ChatMessage(
            id: 'm1',
            seq: 1,
            senderRole: ParticipantRole.astrologer,
            body: 'Namaste',
          ),
        ]),
        rt,
      );
      await c.start();
      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider.value(
            value: c,
            child: BookingChatRoom(
              thread: BookingThread.fromMap({
                'id': 't1',
                'peer': {'name': 'Acharya Ji'},
                'booking': {'id': 'b1', 'title': 'Rudrabhishek'},
                'window': {'can_send': isOpen},
              }),
            ),
          ),
        ),
      );
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        unawaited(c.close());
        await tester.pump(const Duration(seconds: 8));
      });
      for (var i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      return rt;
    }

    testWidgets('it closes while open, the moment the booking is complete', (
      tester,
    ) async {
      final rt = await open(tester, isOpen: true);
      expect(find.text('Acharya Ji'), findsOneWidget);
      expect(find.text('Rudrabhishek'), findsOneWidget);
      expect(canType(tester), isTrue);
      rt.emit({
        'type': 'message.new',
        'data': {
          'id': 'm2',
          'seq': 2,
          'sender_role': 'system',
          'type': 'system_event',
          'meta': {'event': 'booking_completed'},
        },
      });
      for (var i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(find.text('Booking completed'), findsOneWidget);
      expect(find.textContaining('This chat is closed'), findsOneWidget);
      expect(canType(tester), isFalse);
      expect(find.text('Namaste'), findsOneWidget);
    });

    testWidgets('only the astrologer app gets call buttons', (tester) async {
      Future<void> show({required bool isOpen, required bool canCall}) async {
        final c = _room(_Transport(const []), _Realtime());
        final asked = <bool>[];
        await tester.pumpWidget(
          MaterialApp(
            home: BlocProvider.value(
              value: c,
              child: BookingChatRoom(
                key: UniqueKey(),
                onCall: canCall ? ({required video}) => asked.add(video) : null,
                thread: BookingThread.fromMap({
                  'id': 't1',
                  'window': {'can_send': isOpen},
                }),
              ),
            ),
          ),
        );
        await tester.pump();
        final want = isOpen && canCall ? findsOneWidget : findsNothing;
        expect(find.byIcon(Icons.call_rounded), want);
        expect(find.byIcon(Icons.videocam_rounded), want);
        if (isOpen && canCall) {
          await tester.tap(find.byIcon(Icons.videocam_rounded));
          expect(asked, [true]);
        }
        await tester.pumpWidget(const SizedBox());
        unawaited(c.close());
        await tester.pump(const Duration(seconds: 8));
      }

      await show(isOpen: true, canCall: false);
      await show(isOpen: true, canCall: true);
      await show(isOpen: false, canCall: true);
    });

    testWidgets('the opening message speaks to each side', (tester) async {
      const message = ChatMessage(
        id: 'm1',
        senderRole: ParticipantRole.system,
        type: 'system_event',
        body: 'Booking confirmed',
        meta: {
          'event': 'booking_confirmed',
          'product': 'Rudrabhishek',
          'astrologer_name': 'Acharya Ji',
          'customer_name': 'Asha',
        },
      );
      for (final (forAstrologer, words) in [
        (false, 'Your Rudrabhishek is booked'),
        (true, 'Asha has booked Rudrabhishek'),
      ]) {
        await tester.pumpWidget(
          MaterialApp(
            home: BookingWelcomeCard(
              message: message,
              forAstrologer: forAstrologer,
            ),
          ),
        );
        expect(find.text('TalkAcharya'), findsOneWidget);
        expect(find.textContaining(words), findsOneWidget);
      }
    });

    testWidgets('a temple does not promise to call', (tester) async {
      for (final calls in [true, false]) {
        await tester.pumpWidget(
          MaterialApp(
            home: BookingWelcomeCard(
              message: ChatMessage(
                id: 'm1',
                meta: {'product': 'Pooja', 'calls': calls},
              ),
              forAstrologer: false,
            ),
          ),
        );
        expect(
          find.textContaining('call you'),
          calls ? findsOneWidget : findsNothing,
        );
      }
    });

    testWidgets('a finished one opens read-only', (tester) async {
      await open(tester, isOpen: false);
      expect(canType(tester), isFalse);
      expect(find.text('Namaste'), findsOneWidget);
    });
  });
}

ChatController _room(_Transport t, _Realtime rt) => ChatController(
  threadId: 'c1',
  transport: t,
  realtime: rt,
  identity: _Me(),
  tts: _NoTts(),
  stt: _NoStt(),
);

class _Transport implements ChatTransport {
  _Transport(this.messages);
  final List<ChatMessage> messages;
  List<Map<String, dynamic>> now = const [];

  @override
  Future<List<ChatMessage>> history({
    int afterSeq = 0,
    int? beforeSeq,
    int limit = 50,
  }) async => messages.where((m) => m.seq > afterSeq).toList();

  @override
  Future<List<Map<String, dynamic>>> remedies() async => now;

  @override
  Future<List<ChatPin>> pins() async => const [];

  @override
  Future<ChatPresence> presence() async => const ChatPresence();

  @override
  dynamic noSuchMethod(Invocation invocation) => Future<void>.value();
}

class _Realtime implements ChatRealtime {
  final _frames = StreamController<Map<String, dynamic>>.broadcast();
  void emit(Map<String, dynamic> f) => _frames.add(f);

  @override
  Stream<Map<String, dynamic>> frames(String channel) =>
      channel.startsWith('conv:') ? _frames.stream : const Stream.empty();
  @override
  Stream<ConnectionStatus> get connection => const Stream.empty();
  @override
  ConnectionStatus get connectionNow => ConnectionStatus.online;
  @override
  Stream<PresenceEvent> presenceEvents(String channel) => const Stream.empty();
  @override
  Future<void> publish(String channel, Map<String, dynamic> data) async {}
}

class _Me implements ChatIdentity {
  @override
  ParticipantRole get role => ParticipantRole.customer;
  @override
  String get language => 'en';
  @override
  String get userId => 'u1';
  @override
  bool get canDictate => false;
}

class _NoTts implements TtsEngine {
  @override
  final speaking = ValueNotifier<bool>(false);
  @override
  dynamic noSuchMethod(Invocation invocation) => Future<void>.value();
  @override
  void dispose() {}
}

class _NoStt implements SttEngine {
  @override
  final listening = ValueNotifier<bool>(false);
  @override
  dynamic noSuchMethod(Invocation invocation) => Future<void>.value();
  @override
  void dispose() {}
}
