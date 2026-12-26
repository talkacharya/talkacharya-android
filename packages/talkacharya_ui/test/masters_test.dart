import 'package:flutter_test/flutter_test.dart';
import 'package:talkacharya_ui/talkacharya_ui.dart';

Map<String, dynamic> _o(
  String key,
  String label, {
  String hi = '',
  bool active = true,
  bool custom = false,
}) => {
  'key': key,
  'label': label,
  'label_hi': hi,
  'active': active,
  'custom': custom,
};

void main() {
  tearDown(Masters.reset);

  test('a list of numbers', () {
    expect(Masters.numbers('amount', [200, 500]), [200, 500]);
    Masters.load({
      'amount': [
        {'key': '100', 'label': '100', 'active': false},
        {'key': '300', 'label': '300'},
        {'key': 'junk', 'label': 'junk'},
      ],
    });
    expect(Masters.numbers('amount', [200, 500]), [300]);
  });

  String name(String key, {String language = 'en', String builtin = ''}) =>
      Masters.label('topic', key, language: language, builtin: builtin);

  test('without a server list the app uses its own', () {
    expect(Masters.keys('topic', ['a', 'b']), ['a', 'b']);
    expect(name('a', builtin: 'Own'), 'Own');
    Masters.load(null);
    expect(Masters.keys('topic', ['a']), ['a']);
  });

  test('offers what is on, in the order sent', () {
    Masters.load({
      'topic': [_o('b', 'B'), _o('a', 'A', active: false), _o('new', 'New')],
    });
    expect(Masters.keys('topic', ['a', 'b']), ['b', 'new']);
    expect(name('a'), 'A', reason: 'an old record still has a name');
  });

  test("the app's own translation stands until the team changes the words", () {
    Masters.load({
      'topic': [
        _o('a', 'Order', hi: 'ऑर्डर'),
        _o('b', 'Parcel', hi: 'पार्सल', custom: true),
        _o('c', 'Only English', custom: true),
      ],
    });
    expect(name('a', language: 'ta', builtin: 'ஆர்டர்'), 'ஆர்டர்');
    expect(name('b', language: 'hi', builtin: 'x'), 'पार्सल');
    expect(name('b', builtin: 'x'), 'Parcel');
    expect(name('c', language: 'hi'), 'Only English');
  });

  test('an unknown key is made readable', () {
    expect(name('lost_in_post'), 'Lost in post');
  });

  test('odd payloads are ignored, not fatal', () {
    Masters.load({
      'topic': 'x',
      'other': [
        1,
        {'label': 'no key'},
      ],
    });
    expect(Masters.keys('topic', ['a']), ['a']);
    expect(Masters.keys('other', ['a']), ['a']);
  });
}
