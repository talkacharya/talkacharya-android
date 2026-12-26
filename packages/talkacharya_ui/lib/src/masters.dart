/// One option of a list the team manages in the admin panel.
class MasterOption {
  const MasterOption({
    required this.key,
    required this.label,
    this.labelHi = '',
    this.hint = '',
    this.hintHi = '',
    this.active = true,
    this.custom = false,
  });

  factory MasterOption.fromMap(Map<dynamic, dynamic> j) => MasterOption(
    key: '${j['key'] ?? ''}',
    label: '${j['label'] ?? ''}',
    labelHi: '${j['label_hi'] ?? ''}',
    hint: '${j['hint'] ?? ''}',
    hintHi: '${j['hint_hi'] ?? ''}',
    active: j['active'] != false,
    custom: j['custom'] == true,
  );

  final String key;
  final String label;
  final String labelHi;
  final String hint;
  final String hintHi;

  /// Offered to pick from. One switched off still names old records.
  final bool active;

  /// Its words were written by the team, so the app has no translation of it.
  final bool custom;
}

/// The lists from `GET /config` (`masters`): support topics, return reasons,
/// relations and so on. Each app calls [load] with the payload, cached or
/// fresh. Until then, or against a server that has none, every list is the one
/// the app was built with.
class Masters {
  const Masters._();

  static Map<String, List<MasterOption>> _lists = const {};

  static void load(Object? json) {
    if (json is! Map) return; // keep what we have
    _lists = {
      for (final e in json.entries)
        if (e.value is List)
          '${e.key}': [
            for (final o in e.value as List)
              if (o is Map && '${o['key'] ?? ''}'.isNotEmpty)
                MasterOption.fromMap(o),
          ],
    };
  }

  static void reset() => _lists = const {};

  static MasterOption? _find(String group, String key) {
    for (final o in _lists[group] ?? const <MasterOption>[]) {
      if (o.key == key) return o;
    }
    return null;
  }

  /// What to offer, in the team's order; [builtin] when the server sent none.
  static List<String> keys(String group, List<String> builtin) {
    final active = [
      for (final o in _lists[group] ?? const <MasterOption>[])
        if (o.active) o.key,
    ];
    return active.isEmpty ? builtin : active;
  }

  /// The same for a list of whole numbers (amounts, quantities).
  static List<int> numbers(String group, List<int> builtin) {
    final offered = [
      for (final key in keys(group, const [])) ?int.tryParse(key),
    ];
    return offered.isEmpty ? builtin : offered;
  }

  /// What [key] is called in [language]. [builtin] is the app's own
  /// translation, '' when it has none; the team's words win once they changed.
  static String label(
    String group,
    String key, {
    required String language,
    String builtin = '',
  }) {
    final o = _find(group, key);
    if (o != null && (o.custom || builtin.isEmpty)) {
      final text = language == 'hi' && o.labelHi.isNotEmpty
          ? o.labelHi
          : o.label;
      if (text.isNotEmpty) return text;
    }
    return builtin.isNotEmpty ? builtin : _readable(key);
  }

  /// The line under it, '' when there is none.
  static String hint(
    String group,
    String key, {
    required String language,
    String builtin = '',
  }) {
    final o = _find(group, key);
    if (o == null || (!o.custom && builtin.isNotEmpty)) return builtin;
    return language == 'hi' && o.hintHi.isNotEmpty ? o.hintHi : o.hint;
  }

  static String _readable(String key) {
    final words = key.replaceAll('_', ' ').trim();
    return words.isEmpty ? '' : words[0].toUpperCase() + words.substring(1);
  }
}
